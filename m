From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimplugin-luajit2.1-grug-far.nvim
Date: Sat, 16 Aug 2025 19:16:07 +0000
Message-ID: <434296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434296
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

1. `nix flake update`
2. `nixos-rebuild switch --flake /path/to/flake#hostname`
3. Fails with:
```
error: builder for '/nix/store/zaj2g7qjbhhh0yldmjklv8h7fbqq53hh-luajit2.1-grug-far.nvim-1.6.11-1.drv' failed with exit code 2;
```
(full log below)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305084832

### Relevant log output
```console
structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6f26v70xw0x3vj3z2z8f6irng7k2wplx-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
nvim --headless --noplugin -u ./scripts/minimal_init.lua -l ./scripts/test_cli.lua

**Warning**
nvim 0.11.0 recommended for running the tests. It's possible results might differ slightly from CI otherwise.
You can also run the tests with a different nvim with 'make test nvim_path=...'

Total number of cases: 114
Total number of groups: 17

tests/base/test_close.lua: o
tests/base/test_goto.lua: ooo
tests/base/test_history.lua: oooox
tests/base/test_inputs.lua: oooo
tests/base/test_instance_api.lua: oo
tests/base/test_lua_interpreter.lua: oooooo
tests/base/test_open.lua: ooooooooooo
tests/base/test_opts.lua: o
tests/base/test_preview.lua: o
tests/base/test_quickfix.lua: oo
tests/base/test_replace.lua: oooooooo
tests/base/test_search.lua: oooooooooooooooooooooooo
tests/base/test_sync.lua: oooooooo
tests/base/test_toggle_flags.lua: o
tests/base/test_toggle_instance.lua: oo
tests/base/test_ui.lua: ooooooooooooooooooooooooooo
tests/base/test_utils.lua: oooooooo

Fails (1) and Notes (0)
FAIL in tests/base/test_history.lua | replacement interpreter swaps when reloading from history: tests/base/test_history.lua:168: Error executing lua callba>
    "substitute"
     ^

  stack traceback:
        [C]: in function 'error'
        ....3/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:266: in function 'get_query'
        ....3/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:107: in function 'set_conceal_lines'
        ....3/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:146: in function 'new'
        /build/source/lua/grug-far/render/treesitter.lua:113: in function '_attach_lang'
        /build/source/lua/grug-far/render/treesitter.lua:82: in function 'attach'
        /build/source/lua/grug-far/render/input.lua:101: in function 'renderInput'
        /build/source/lua/grug-far/render.lua:46: in function 'render'
        /build/source/lua/grug-far/farBuffer.lua:350: in function </build/source/lua/grug-far/farBuffer.lua:349>
  Traceback:
    tests/base/test_history.lua:168

make: *** [Makefile:11: test] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250811.ddae11e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/jc20fn62lhbsjmhji3pjji3dq7n73m3k-source`

### Notify maintainers

@teto

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434296
