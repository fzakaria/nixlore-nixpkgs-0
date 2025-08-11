From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nettools: rx/tx packets count is always zero
Date: Mon, 11 Aug 2025 08:39:59 +0000
Message-ID: <432750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432750
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

when running command
```bash
ifconfig
```
The tx/rx packets counters are always zero.

### Steps to reproduce
```bash
ifconfig 
```
Then the output is like:
```bash
eno3np2: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.4.49  netmask 255.255.255.0  broadcast 192.168.4.255
        inet6 ...  prefixlen 64  scopeid 0x0<global>
        inet6 ...  prefixlen 64  scopeid 0x0<global>
        inet6 ...  prefixlen 64  scopeid 0x20<link>
        ether ...  txqueuelen 1000  (Ethernet)
        RX packets 0  bytes 0 (0.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 0  bytes 0 (0.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
```
It is clearly the RX/TX packets == 0 always. Actually ALL interfaces have zero RX/TX packets counts. But I'm quiet sure there has to be data flowing through this interface.

### Expected behaviour

There should be correct RX/TX values

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```bash
sudo nix-shell -p nix-info --run "nix-info -m"                                                         1 ↵  1739  16:37:49 
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/7d0871d6pn8r51sbpclclg56mmrq761a-nix-info
copying path '/nix/store/7d0871d6pn8r51sbpclclg56mmrq761a-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/030zwnyrng6gx425qdzmvdi9aqasi27m-nixos-25.05/nixos`

```
### Notify maintainers

"This package has no maintainers."
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432750
