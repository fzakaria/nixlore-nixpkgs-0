From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.25.1 -> 0.25.2
Date: Mon, 09 Feb 2026 21:48:58 +0000
Message-ID: <488556.c3874047754@nixpkgs.nixlore.dev>
In-Reply-To: <488556@nixpkgs.nixlore.dev>
References: <488556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488556#issuecomment-3874047754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it fails with:
```
error: linking with `/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/cc" "-Wl,-exported_symbols_list" "-Wl,/nix/var/nix/builds/nix-66862-1969714248/rustcO2j0e3/list" "<1 object files omitted>" "/nix/var/nix/builds/nix-66862-1969714248/rustcO2j0e3/{libtree_sitter-622edb25>
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Undefined symbols for architecture x86_64:
            "_luaL_callmeta", referenced from:
                mlua::util::error::error_traceback::h9615dbd23b29b8bb in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
            "_luaL_checkstack", referenced from:
                mlua::util::error::init_error_registry::destructed_error::h3facd090fed101a8 in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
                mlua::util::error::init_error_registry::error_tostring::ha138a15f98419109 in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
                mlua::state::raw::RawLua::create_async_callback::unpack::h02d6285969e17231 in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
                mlua_sys::lua52::compat::lua_rotate::hae8e216f0870d1a4 in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
                mlua_sys::lua52::compat::luaL_requiref::h9b78f742b21a55e6 in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
            "_luaL_error", referenced from:
                mlua::util::error::error_traceback::h9615dbd23b29b8bb in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
            "_luaL_getmetafield", referenced from:
                mlua::util::error::error_traceback::h9615dbd23b29b8bb in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
            "_luaL_getsubtable", referenced from:
                mlua_sys::lua52::compat::luaL_requiref::h9b78f742b21a55e6 in lux_lua.lux_lua.5b1defe248a236d3-cgu.0.rcgu.o
...
```
