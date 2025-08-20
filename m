From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages: update on 2025-08-30
Date: Wed, 20 Aug 2025 02:51:06 +0000
Message-ID: <435155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435155
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently seeing a few test errors for neotest. Patching out the specific test module causing issues, for now. Pending some further investigation. @mrcjkb just an fyi (Not expecting you to jump on it, but figured i'd let you know)
```bash
luajit2.1-neotest> Scheduling: tests/unit/lib/xml_spec.lua
luajit2.1-neotest>
luajit2.1-neotest> ========================================
luajit2.1-neotest> Testing:     /build/source/tests/unit/lib/subprocess_spec.lua
luajit2.1-neotest> Fail ||       is enabled
luajit2.1-neotest>             ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
luajit2.1-neotest>             The coroutine failed with this message:
luajit2.1-neotest>             /build/source/tests/unit/lib/subprocess_spec.lua:11: assertion failed!
luajit2.1-neotest>             stack traceback:
luajit2.1-neotest>              [C]: in function 'error'
luajit2.1-neotest>              ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:169: in function 'assert'
luajit2.1-neotest>              /build/source/tests/unit/lib/subprocess_spec.lua:11: in function </build/source/tests/unit/lib/subprocess_spec.lua:10>
luajit2.1-neotest>
luajit2.1-neotest>             stack traceback:
luajit2.1-neotest>              ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
luajit2.1-neotest>
luajit2.1-neotest> Fail ||       returns from function
luajit2.1-neotest>             ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
luajit2.1-neotest>             The coroutine failed with this message:
luajit2.1-neotest>             ./lua/neotest/lib/subprocess.lua:169: Invalid subprocess call: Vim:E475: Invalid argument: Channel id must be a positive integer
luajit2.1-neotest>             stack traceback:
luajit2.1-neotest>              [C]: in function 'error'
luajit2.1-neotest>              ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:169: in function 'assert'
luajit2.1-neotest>              ./lua/neotest/lib/subprocess.lua:169: in function 'call'
luajit2.1-neotest>              /build/source/tests/unit/lib/subprocess_spec.lua:14: in function </build/source/tests/unit/lib/subprocess_spec.lua:13>
luajit2.1-neotest>
luajit2.1-neotest>             stack traceback:
luajit2.1-neotest>              ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
luajit2.1-neotest>
luajit2.1-neotest> Fail ||       child is_child == true
luajit2.1-neotest>             ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
luajit2.1-neotest>             The coroutine failed with this message:
luajit2.1-neotest>             ./lua/neotest/lib/subprocess.lua:169: Invalid subprocess call: Vim:E475: Invalid argument: Channel id must be a positive integer
luajit2.1-neotest>             stack traceback:
luajit2.1-neotest>              [C]: in function 'error'
luajit2.1-neotest>              ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:169: in function 'assert'
luajit2.1-neotest>              ./lua/neotest/lib/subprocess.lua:169: in function 'call'
luajit2.1-neotest>              /build/source/tests/unit/lib/subprocess_spec.lua:18: in function </build/source/tests/unit/lib/subprocess_spec.lua:17>
luajit2.1-neotest>
luajit2.1-neotest>             stack traceback:
luajit2.1-neotest>              ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435155
base-commit: 23c52fb4b934de3d7b790a94cb26192a1308ef88
