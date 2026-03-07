From: "bogdanbiv" <bogdanbiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbird: Netbird Service does not start, connect is not actually possible
Date: Sat, 07 Mar 2026 08:22:11 +0000
Message-ID: <497484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497484
X-GitHub-Login: bogdanbiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Executed ` sudo nixos-rebuild switch --upgrade`
Did not restart after installing. It seems the service does not exist at all. I would have manually started it otherwise.

### Steps to reproduce

  environment.systemPackages = with pkgs; [
     netbird-ui
     netbird
  ];
  system.stateVersion = "25.11";
}

### Expected behaviour

netbird service should be started and allow it work in background

### Screenshots

_No response_

### Relevant log output
```console
$ netbird version
0.60.2

$ netbird service status
Error: get service status: the service is not installed

$ netbird up --setup-key <UUID_HERE>
2026-03-07T09:49:20+02:00 INFO ./caller_not_available:0: 2026/03/07 09:49:20 WARNING: [core] [Channel #1 SubChannel #2]grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, BalancerAttributes: {"<%!p(pickfirstleaf.managedByPickfirstKeyType={})>": "<%!p(bool=true)>" }}. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
2026-03-07T09:49:21+02:00 INFO ./caller_not_available:0: 2026/03/07 09:49:21 WARNING: [core] [Channel #1 SubChannel #2]grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, BalancerAttributes: {"<%!p(pickfirstleaf.managedByPickfirstKeyType={})>": "<%!p(bool=true)>" }}. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
2026-03-07T09:49:23+02:00 INFO ./caller_not_available:0: 2026/03/07 09:49:23 WARNING: [core] [Channel #1 SubChannel #2]grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, BalancerAttributes: {"<%!p(pickfirstleaf.managedByPickfirstKeyType={})>": "<%!p(bool=true)>" }}. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
2026-03-07T09:49:25+02:00 INFO ./caller_not_available:0: 2026/03/07 09:49:25 WARNING: [core] [Channel #1 SubChannel #2]grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, BalancerAttributes: {"<%!p(pickfirstleaf.managedByPickfirstKeyType={})>": "<%!p(bool=true)>" }}. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
2026-03-07T09:49:30+02:00 INFO ./caller_not_available:0: 2026/03/07 09:49:30 WARNING: [core] [Channel #1 SubChannel #2]grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, BalancerAttributes: {"<%!p(pickfirstleaf.managedByPickfirstKeyType={})>": "<%!p(bool=true)>" }}. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
Error: failed to connect to daemon error: context deadline exceeded
If the daemon is not running please run: 
netbird service install 
netbird service start
```
### Additional context

Issue #292106 seems similar. I applied the fix from there, I manually created /var/run/netbird
```bash
$ sudo mkdir /var/run/netbird/
[sudo] password for nnnnnn: 

$ sudo mkdir /var/run/netbird/
mkdir: cannot create directory ‘/var/run/netbird/’: File exists

sudo netbird service restart
Error: restart service: exit status 5

$ ls /var/run/netbird/sock
ls: cannot access '/var/run/netbird/sock': No such file or directory

$ sudo netbird service status
[sudo] password for nnnnnn: 
Error: get service status: the service is not installed

$ sudo netbird service install
Error: install service: open /etc/systemd/system/netbird.service: read-only file system
```
After reboot:
```bash 
$ sudo mkdir /var/run/netbird/

$ sudo netbird service install
Error: install service: open /etc/systemd/system/netbird.service: read-only file system

$ sudo netbird up
2026-03-07T10:33:40+02:00 INFO ./caller_not_available:0: 2026/03/07 10:33:40 WARNING: [core] [Channel #1 SubChannel #2]grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, BalancerAttributes: {"<%!p(pickfirstleaf.managedByPickfirstKeyType={})>": "<%!p(bool=true)>" }}. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
```
### System metadata

[nnnnnn@nixos:~]
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 25.11 (Xantusia), 25.11.6913.fabb8c9deee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/whilq7inyndwdakb4syfvjprdmj2bb7g-nixos-25.11/nixos`

### Notify maintainers

[Krzysztof Nazarewski](https://github.com/nazarewk) <[nixpkgs@kdn.im](mailto:nixpkgs@kdn.im)>
[Saturn745](https://github.com/saturn745) <[git-commits.rk7uq@aleeas.com](mailto:git-commits.rk7uq@aleeas.com)>
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497484
