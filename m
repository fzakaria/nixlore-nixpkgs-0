From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cgui: fix build with gcc15
Date: Sat, 09 May 2026 04:44:29 +0000
Message-ID: <518265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518265
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- #516381
- https://hydra.nixos.org/build/326784121

```
examples/25viewer.c: In function 'GUI_start':
examples/25viewer.c:22:26: error: passing argument 4 of 'AddButton' from incompatible pointer type [-Wincompatible-pointer-types]
   22 |    AddButton(LEFT,"Quit",quit,NULL);
      |                          ^~~~
      |                          |
      |                          void (*)(void)
In file included from ./include/cgui.h:8,
                 from examples/25viewer.c:9:
./include/cgui.h:132:79: note: expected 'void (*)(void *)' but argument is of type 'void (*)(void)'
  132 | CGUI_FUNC(int, AddButton, (int x, int y, const char *label, CGUI_METHOD(void, CallBack, (void *data)), void *data));
      |                                                                         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~
./include/cgui/cguicfg.h:325:62: note: in definition of macro 'CGUI_FUNC'
  325 |    #define CGUI_FUNC(type, name, args)             type name args
      |                                                              ^~~~
./include/cgui.h:132:61: note: in expansion of macro 'CGUI_METHOD'
  132 | CGUI_FUNC(int, AddButton, (int x, int y, const char *label, CGUI_METHOD(void, CallBack, (void *data)), void *data));
      |                                                             ^~~~~~~~~~~
examples/25viewer.c:13:6: note: 'quit' declared here
   13 | void quit()
      |      ^~~~
```

A really small problem in an example.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518265
base-commit: d043344a571d679dee9bec94b39c4648aea78d48
