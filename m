From: "bubu-bubu-85" <bubu-bubu-85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-wg : impossible to rebuild system with linux 6.19
Date: Sun, 05 Apr 2026 18:25:00 +0000
Message-ID: <507018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507018
X-GitHub-Login: bubu-bubu-85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Using amnezia-wg and linux 6.19 isn't possible.
I will go on a build error 

### Steps to reproduce

* Change your configuration.nix to use amnezia-wg package
* Use Linux zen kernel (`boot.kernelPackages = pkgs.linuxPackages_zen`)
* Do a `nixos-rebuild switch --upgrade `

### Expected behaviour

System is rebuilt with success.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/vfbajb871vhb3f63ng88ac7m3gq4j66d-amneziawg-1.0.20251009.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/yc97hhkgwjlxhwnwaiqf42m7g57iqmy1-amneziawg-1.0.20251009
       Last 25 log lines:
       > cookie.c:88:23: error: passing argument 2 of 'blake2s' makes integer from pointer without a cast [-Wint-conversion]
       >    88 |         blake2s(mac2, message, cookie, COOKIE_LEN, len, COOKIE_LEN);
       >       |                       ^~~~~~~
       >       |                       |
       >       |                       const void *
       > /nix/store/w2afwgasywajyvp3pk5vffbhlri2f9s5-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/crypto/blake2s.h:145:50: note: expected 'size_t' {aka 'long unsigned int'} but argument is of type 'const void *'
       >   145 | static inline void blake2s(const u8 *key, size_t keylen,
       >       |                                           ~~~~~~~^~~~~~
       > cookie.c:88:52: error: passing argument 5 of 'blake2s' makes pointer from integer without a cast [-Wint-conversion]
       >    88 |         blake2s(mac2, message, cookie, COOKIE_LEN, len, COOKIE_LEN);
       >       |                                                    ^~~
       >       |                                                    |
       >       |                                                    size_t {aka long unsigned int}
       > /nix/store/w2afwgasywajyvp3pk5vffbhlri2f9s5-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/crypto/blake2s.h:147:32: note: expected 'u8 *' {aka 'unsigned char *'} but argument is of type 'size_t' {aka 'long unsigned int'}
       >   147 |                            u8 *out, size_t outlen)
       >       |                            ~~~~^~~
       > cookie.c: In function 'make_cookie':
       > cookie.c:94:30: error: storage size of 'state' isn't known
       >    94 |         struct blake2s_state state;
       >       |                              ^~~~~
       > cookie.c:94:30: warning: unused variable 'state' [-Wunused-variable]
       > make[3]: *** [/nix/store/w2afwgasywajyvp3pk5vffbhlri2f9s5-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: cookie.o] Error 1
       > make[2]: *** [/nix/store/w2afwgasywajyvp3pk5vffbhlri2f9s5-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
       > make[1]: *** [/nix/store/w2afwgasywajyvp3pk5vffbhlri2f9s5-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
       > make: *** [Makefile:27: module] Error 2
       For full logs, run:
         nix log /nix/store/vfbajb871vhb3f63ng88ac7m3gq4j66d-amneziawg-1.0.20251009.drv
error: Cannot build '/nix/store/pm1yk50p7dwj44mpr4y42xnb661j1v7j-linux-zen-6.19.9-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sf6dd5h64mqy5pikpblmcm6dfy9jib3c-linux-zen-6.19.9-modules
error: Cannot build '/nix/store/3b76xbi4hlq4r2abi2chaxdvmm5n4hng-nixos-system-myhost-25.11.20260401.bcd464c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lyaa8qah1xkkpylw9rlfj65sa5ab9h55-nixos-system-myhost-25.11.20260401.bcd464c
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/user1/Scripts/nixconf#nixosConfigurations."myhost".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`


### Notify maintainers



---
@averyanalex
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
GitHub: https://github.com/NixOS/nixpkgs/issues/507018
