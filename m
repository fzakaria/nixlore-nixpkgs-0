From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rtorrent: dump core
Date: Mon, 22 Sep 2025 10:12:09 +0000
Message-ID: <445186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445186
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I run rTorrent as a systemd service, it starts but fails to change the owner (chown) of rpc.sock file, which causes a core dump, as shown in the logs.

### Steps to reproduce

`services.rtorrent.enable = true`

### Expected behaviour

rTorrent systemd service runs without errors.

### Relevant log output

journalctl -u rtorrent.service
```
Sep 22 15:27:10 nixos systemd[1]: Starting rTorrent system service...
Sep 22 15:27:10 nixos systemd[1]: Started rTorrent system service.
Sep 22 15:27:12 nixos systemd-coredump[1495]: [🡕] Process 1493 (chown) of user 998 dumped core.
                                              
                                              Module libgmp.so.10 without build-id.
                                              Module libattr.so.1 without build-id.
                                              Module libacl.so.1 without build-id.
                                              Stack trace of thread 1493:
                                              #0  0x00007f181606e1ce fchownat (libc.so.6 + 0x1101ce)
                                              #1  0x0000000000427bd5 chown_files (/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/coreutils + 0x27bd5)
                                              #2  0x0000000000426de5 single_binary_main_chown (/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/coreutils + 0x26de5)
                                              #3  0x000000000040b0a6 launch_program (/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/coreutils + 0xb0a6)
                                              #4  0x000000000040905a main (/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/coreutils + 0x905a)
                                              #5  0x00007f1815f884d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                              #6  0x00007f1815f8859b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                              #7  0x000000000040a5c5 _start (/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/coreutils + 0xa5c5)
                                              ELF object binary architecture: AMD x86-64
```
[execute.log](https://github.com/user-attachments/files/22463881/execute.log)

### Additional context

I'm using [impermanence](https://github.com/nix-community/impermanence) module for filesystem configuration (part of the system is on tmpfs, the other on f2fs), so it might be related (though in general it shouldn't affect services).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250920.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/fdvi1l7h5dqlpm2ycdsy7mb9i9mz47a1-source`

### Notify maintainers

@iv-nn
@ebzzry
@codyopel
@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445186
