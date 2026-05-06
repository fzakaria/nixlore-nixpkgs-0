From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mcrypt: fix build with gcc15
Date: Wed, 06 May 2026 00:05:58 +0000
Message-ID: <517068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517068
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- #516381
- https://hydra.nixos.org/build/326832173

```
In file included from extra.c:24:
./defines.h:167:14: error: conflicting types for 'crypt'; have 'char *(void)'
  167 | extern char *crypt(); /* libufc */
      |              ^~~~~
In file included from /nix/store/vh0jy0l1hl4gpf3fwi293sql0zmx5hif-mhash-0.9.9.9/include/mutils/mincludes.h:78,
                 from /nix/store/vh0jy0l1hl4gpf3fwi293sql0zmx5hif-mhash-0.9.9.9/include/mhash.h:6,
                 from ./defines.h:8:
/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/unistd.h:1162:14: note: previous declaration of 'crypt' with type 'char *(const char *, const char *)'
 1162 | extern char *crypt (const char *__key, const char *__salt)
      |              ^~~~~
extra.c:71:7: error: conflicting types for 'my_getpass'; have 'char *(char *)'
   71 | char *my_getpass(char *prt)
      |       ^~~~~~~~~~
In file included from extra.c:27:
extra.h:17:7: note: previous declaration of 'my_getpass' with type 'char *(void)'
   17 | char *my_getpass();
      |       ^~~~~~~~~~
extra.c: In function 'my_getpass':
extra.c:78:17: warning: the comparison will always evaluate as 'false' for the address of 'ztmp' will never be NULL [-Waddress]
   78 |         if (ztmp==NULL) return NULL;
      |                 ^~
extra.c:74:21: note: 'ztmp' declared here
   74 |         static char ztmp[MAX_KEY_LEN];
      |                     ^~~~
...
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517068
base-commit: 002588ccd9cb69827511e92985118b4fee3f6729
