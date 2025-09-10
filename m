From: "syudoer" <syudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: muse-sounds-manager: openssl isn't linked properly
Date: Wed, 10 Sep 2025 13:37:19 +0000
Message-ID: <441774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441774
X-GitHub-Login: syudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If I start installing any sound pack I get:
```
/run/current-system/sw/bin/muse-sounds-manager: symbol lookup error: /nix/store/88q79dfk3kgmxq0d783vdzvcg7mg7hpa-muse-sounds-manager-2.0.4.872/bin/libServiceCore.so: undefined symbol: OpenSSL_version_num
```
 
extra details:
```
$ ldd /nix/store/88q79dfk3kgmxq0d783vdzvcg7mg7hpa-muse-sounds-manager-2.0.4.872/bin/libServiceCore.so

linux-vdso.so.1 (0x00007f33d0cb6000) libstdc++.so.6 => /nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib/libstdc++.so.6 (0x00007f33d0000000) libm.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libm.so.6 (0x00007f33d0318000) libgcc_s.so.1 => /nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007f33d0c82000) libc.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 (0x00007f33cfc00000) /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f33d0cb8000)
```

### Steps to reproduce

I use proxy so I set 
```
$ export all_proxy=socks5://127.0.0.1:2080
$ export ALL_PROXY=socks5://127.0.0.1:2080
```
and and then  run muse-sound-manager
```
muse-sounds-manager # cause error eventually 
# or
nix-shell -p openssl --run "muse-sounds-manager" # works normally (UPDATE: no, it doesn't, but this way I've managed to install a couple of packs. I don't know why it crashed only after the process had finished)
```

### Expected behaviour

No error should occur

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`


### Notify maintainers


@orivej 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/441774
