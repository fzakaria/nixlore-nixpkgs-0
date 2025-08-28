From: "larsjohnsen" <larsjohnsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: MAC address collision when multiple interfaces use same VLAN ID
Date: Thu, 28 Aug 2025 20:23:49 +0000
Message-ID: <438019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438019
X-GitHub-Login: larsjohnsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When configuring multiple virtual network interfaces with the same VLAN ID in NixOS VMs using `virtualisation.interfaces`, all interfaces receive identical MAC addresses. This makes the testing certain network scenarios challenging.

### Steps to reproduce

1. Create a NixOS test (`test.nix`) with multiple interfaces assigned to the same VLAN:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.testers.runNixOSTest {
  name = "vlan-duplicate-mac-bug";
  
  nodes = {
    machine = {
      virtualisation = {
        interfaces = {
          eth1.vlan = 1;
          eth2.vlan = 1;
        };
      };
    };
  };
  
  testScript = ''
    machine.wait_for_unit("network.target")
    
    first_mac = machine.succeed("cat /sys/class/net/eth1/address").strip()
    second_mac = machine.succeed("cat /sys/class/net/eth2/address").strip()
    
    print(f"eth1 MAC: {first_mac}")
    print(f"eth2 MAC: {second_mac}")
    
    print(machine.succeed("ip link"))

    if first_mac == second_mac:
        print(f"FAIL: Both interfaces have the same MAC address: {first_mac}")
        print("This is a bug - VLAN interfaces should have unique MAC addresses")
        raise Exception(f"Duplicate MAC addresses detected: {first_mac}")
    else:
        print("PASS: Interfaces have unique MAC addresses")
  '';
}
```
2. Run the test: `nix-build test.nix && ./result/bin/nixos-test-driver`

### Expected behaviour

Each network interface should have a unique MAC address, even when assigned to the same VLAN.

### Screenshots

_No response_

### Relevant log output
```console
machine: (finished: waiting for unit network.target, in 4.99 seconds)
machine: must succeed: cat /sys/class/net/eth1/address
machine: (finished: must succeed: cat /sys/class/net/eth1/address, in 0.01 seconds)
machine: must succeed: cat /sys/class/net/eth2/address
machine: (finished: must succeed: cat /sys/class/net/eth2/address, in 0.01 seconds)
eth1 MAC: 52:54:00:12:01:01
eth2 MAC: 52:54:00:12:01:01
machine: must succeed: ip link
machine: (finished: must succeed: ip link, in 0.01 seconds)
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP mode DEFAULT group default qlen0
    link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
    altname enp0s3
    altname ens3
    altname enx525400123456
3: eth1: <NO-CARRIER,BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state DOWN mode DEFAULT group0
    link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
    altname enp0s9
    altname ens9
4: eth2: <NO-CARRIER,BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state DOWN mode DEFAULT group0
    link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
    altname enp0s10
    altname ens10
    altname enx525400120101

FAIL: Both interfaces have the same MAC address: 52:54:00:12:01:01
This is a bug - VLAN interfaces should have unique MAC addresses
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438019
