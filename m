From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Sun, 16 Aug 2026 15:02:03 +0000
Message-ID: <505419.c5308066421@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#issuecomment-5308066421
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pushed another round. a self-review turned up a real runtime bug I had shipped in the first version, so leading with that.

**hyprland-config needed a `lua` interpreter at runtime and never got one.** the Lua reader resolves its interpreter at call time via `shutil.which` over `("lua", "lua5.5", "lua5.4", ...)`, and Hyprland links Lua internally rather than installing a `lua` binary - so on NixOS every read of a Lua-mode config raised `LuaReaderError` and hyprmod could not load the config it exists to edit. `lua5_4` was only in `nativeCheckInputs`, which satisfied the tests and hid the gap completely. now patched to an absolute store path, which fixes every consumer of the library rather than just hyprmod:

```nix
postPatch = ''
  substituteInPlace src/hyprland_config/_lua/_read/_runner.py \
    --replace-fail '_LUA_BINARY_CANDIDATES = ("lua", "lua5.5", "lua5.4", "lua5.3", "lua5.2")' \
                   '_LUA_BINARY_CANDIDATES = ("${lib.getExe lua5_4}",)'
'';
```

the `HYPRLAND_CONFIG_LUA` env override upstream provides still takes precedence, so this does not lock anyone out of a different interpreter.

rest of the round:

- dropped `pygobject-stubs` from hyprmod's `dependencies` - upstream has it under `[dependency-groups].dev`, it is PEP 561 stubs with no runtime code, and we were propagating it to every consumer
- enabled hyprmod's test suite under `xvfb-run`: 899 passing, nothing disabled. see the correction in the thread above - my earlier "the tests segfault" claim was wrong
- dropped `__structuredAttrs` from the five python-modules. `nixpkgs-vet` only validates `pkgs/by-name`, so NPV-166 never applied to them, and only 14 of ~9.4k existing python-modules set it. kept on `hyprmod`, where the rule does apply
- added `meta.changelog` and `meta.platforms = linux` to all six
- rewrote the `ruff` comment in hyprland-schema to record *why* it is a check input: `generate_schema.py` formats the module it emits with ruff and `test_generate.py` asserts on the resulting quote style, so dropping ruff silently breaks that test

test totals: schema 148, socket 83, config 893, monitors 156, state 152, hyprmod 899.

two things I did **not** do, happy to if you want them:

- `hyprland-state`, `hyprland-monitors` and `hyprland-schema` could be bumped to 0.4.6 / 0.9.0 / 0.7.1. every lower bound is already satisfied so nothing is broken, but init PRs usually land at the current tag
- hyprmod's closure is 1.0 GiB, mostly `glib-dev` / `gobject-introspection-dev` / `gettext` landing in the wrapper PATH through `gappsWrapperArgs`. looks endemic to GTK+python packages here rather than specific to this PR, so I left it alone

*drafted with Claude Code (claude-fable-5)*
