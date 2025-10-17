From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.lux-lua: not added to `LUA_CPATH` when used with `withPackages`
Date: Fri, 17 Oct 2025 04:51:29 +0000
Message-ID: <452815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452815
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

nixpkgs currently uses LuaRocks to build most Lua packages (via `buildLuarocksPackage`), and thereby assumes Lua packages and LuaRocks packages are the same.

Because `luaPackages.lux-lua` isn't a LuaRocks package, it isn't added to the `LUA_CPATH` when used with `lua.withPackages`, like LuaRocks packages are.
This potentially raises a more general question: **_Should there be an interface for building non-LuaRocks packages that takes care of ensuring they are added to the `LUA_PATH` and `LUA_CPATH`?_**

cc @teto

### Steps to reproduce

```
> nix-shell -p 'lua.withPackages(ps: [ps.lux-lua])'
> lua -e 'require("lux-lua")'
/nix/store/in4wbykrjn7sh6nh4dramn65a334sk59-lua-5.1.5/bin/lua: (command line):1: module 'lux-lua' not found:
```

### Expected behaviour

`lua -e 'require("lux-lua")'` should succeed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Related:

- https://github.com/lumen-oss/lux/discussions/1131
- https://github.com/lumen-oss/lux/issues/1132

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.52, NixOS, 25.11 (Xantusia), 25.11.20251012.cf3f5c4`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/la80d03vcf555bkcjp84cij5c4i63m5n-source`

### Notify maintainers


@NixOS/lua 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452815
