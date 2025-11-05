// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.23;

import "forge-std/Script.sol";
import "../src/v07/EntryPoint.sol";

contract DeployEntryPointV07 is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        EntryPoint entryPoint = new EntryPoint();

        vm.stopBroadcast();

        console.log("EntryPoint v0.7 deployed at:", address(entryPoint));
    }
}
