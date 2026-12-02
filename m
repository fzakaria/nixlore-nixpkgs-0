From: "The-Linker15" <The-Linker15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dusklight
Date: Wed, 02 Dec 2026 04:44:53 +0000
Message-ID: <596425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596425
X-GitHub-Login: The-Linker15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Failure when building

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/yywy49yifw79nixivn2xwpp2rxv6gbmx-dusklight-2.0.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bfmcj5l71dl2nlr943ddkg0ghrjlyy8i-dusklight-2.0.3
       Last 25 log lines:
       >       |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    38 |         .addFunction("replace_sound_table_effect", replace_sound_table_effect)
       >       |         ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/xg50zm3fw17c7xqr48fsi9gnkl1sj5j4-source/Source/LuaBridge/detail/LuaHelpers.h:118:39: error: invalid user-defined conversion from 'luabridge::lua_newuserdata_x<detail::UserdataValue<luau_runtime::services::audio_res::LuaSoundTableHandle> >(lua_State*, size_t)::<lambda(void*)>' to 'lua_Destructor' {aka 'void (*)(lua_State*, void*)'} [-fpermissive]
       >   118 |     return lua_newuserdatadtor(L, sz, [](void* x)
       >       |                                       ^~~~~~~~~~~
       >   119 |     {
       >       |     ~
       >   120 |         T* object = static_cast<T*>(x);
       >       |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >   121 |         object->~T();
       >       |         ~~~~~~~~~~~~~
       >   122 |     });
       >       |     ~
       >   • candidate is: 'constexpr luabridge::lua_newuserdata_x<detail::UserdataValue<luau_runtime::services::audio_res::LuaSoundTableHandle> >(lua_State*, size_t)::<lambda(void*)>::operator void (*)(void*)() const' (near match)
       >     /nix/store/xg50zm3fw17c7xqr48fsi9gnkl1sj5j4-source/Source/LuaBridge/detail/LuaHelpers.h:118:39:
       >       118 |     return lua_newuserdatadtor(L, sz, [](void* x)
       >           |                                       ^
       >     • no known conversion from 'void (*)(void*)' to 'lua_Destructor' {aka 'void (*)(lua_State*, void*)'}
       > /nix/store/1x113my473yzavj0xlq83k884fgcz4dh-source/VM/include/lua.h:217:75: note: initializing argument 3 of 'void* lua_newuserdatadtor(lua_State*, size_t, lua_Destructor)'
       >   217 | LUA_API void* lua_newuserdatadtor(lua_State* L, size_t sz, lua_Destructor dtor);
       >       |                                                            ~~~~~~~~~~~~~~~^~~~
       > [750/2201] Building CXX object CMakeFiles/dusklight.dir/cmake_pch.hxx.gch
       > [751/2201] Building CXX object CMakeFiles/dusk_internal.dir/cmake_pch.hxx.gch
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/yywy49yifw79nixivn2xwpp2rxv6gbmx-dusklight-2.0.3.drv
error: Cannot build '/nix/store/58357ifj7q3xq3bh2d6w5fvgy0j9bpms-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/829bw8km32i2rh4q8k9ag7lk72a122f4-system-path
error: Cannot build '/nix/store/f084k2shq41myzq1vjbcj0znglpmwc97-nixos-system-nixos-27.05.20261129.e713fda.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/54sj4g3zqn4dpm6vjp0s2n94jd0826mw-nixos-system-nixos-27.05.20261129.e713fda
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

@liberodark

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596425
