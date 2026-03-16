From: "skorobogatydmitry" <skorobogatydmitry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables: nft crashes with core dump from calico's commands
Date: Mon, 16 Mar 2026 17:35:45 +0000
Message-ID: <500465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500465
X-GitHub-Login: skorobogatydmitry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`calico-node` unable to run `nft -f -` command, as the `nft` crashes with core dump.


### Steps to reproduce

- install nixos with nftables enabled
- install kubernetes by adding the following to the config:
  ```
  services.kubernetes = {
    roles = ["master" "node"];
    masterAddress = "192.168.122.54";
    apiserver.allowPrivileged = true; # is required for Calico
    proxy.enable = false;
    flannel.enable = false;
  };
  ```
- run `kubectl rollout restart -n calico-system daemonset/calico-node` to make sure the calico-node's trying to start
- run `coredumpctl list`

### Expected behaviour

calico-node is able to execute its commands with the `nft` tool

### Screenshots

_No response_

### Relevant log output

```console
`coredumpctl info` output:

           PID: 12198 (nft)
           UID: 0 (root)
           GID: 0 (root)
        Signal: 11 (SEGV)
     Timestamp: Mon 2026-03-16 21:05:33 +04 (18min ago)
  Command Line: /usr/sbin/nft -f -
    Executable: /usr/sbin/nft
 Control Group: /kubepods.slice/kubepods-besteffort.slice/kubepods-besteffort-pod4f8ae32a_ab43_4fad_a8bf_81ef108cb01b.slice/cri-containerd-53f0a8620891ba43835985085fdcef5be9f9433458530d76ce7566b279acd813.scope
          Unit: cri-containerd-53f0a8620891ba43835985085fdcef5be9f9433458530d76ce7566b279acd813.scope
         Slice: kubepods-besteffort-pod4f8ae32a_ab43_4fad_a8bf_81ef108cb01b.slice
       Boot ID: ae314fea1de942b587a14f1991400db6
    Machine ID: 912cf7ba8c574dfaa2402817d3632169
      Hostname: nixk8s-vm
       Storage: /var/lib/systemd/coredump/core.nft.0.ae314fea1de942b587a14f1991400db6.12198.1773680733000000.zst (present)
  Size on Disk: 291.9K
       Message: Process 12198 (nft) of user 0 dumped core.
                
                Stack trace of thread 2732:
                #0  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64


respective `calico-node`'s log line: `2026-03-16 17:26:18.897 [WARNING][2281] felix/ipsets.go 350: Failed to resync with dataplane error=error listing nftables sets: failed to run nft: signal: segmentation fault (core dumped) family="inet"`
```

### Additional context

Package version is 1.1.5

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nyb412rmpdv4wx11vvs499mqggzzdv22-stdenv-linux
copying path '/nix/store/nyb412rmpdv4wx11vvs499mqggzzdv22-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.6010.2594032e2ed3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11-small"`
 - nixpkgs: `/nix/store/dvdih4qyyrralqm8agh6f8ca5rbrn39i-nixos-25.11-small/nixos`


### Notify maintainers

@Izorkin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500465
