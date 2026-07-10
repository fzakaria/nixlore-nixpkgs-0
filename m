From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.modules: Implement options merging for `deferredModule`
Date: Fri, 10 Jul 2026 11:13:40 +0000
Message-ID: <540291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540291
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/d030e2109fd491e32cb48df54d100aa608551298 implemented a shorthand form for declaring options in submodules.

I.e., instead of
```nix
let
  inherit (import <nixpkgs> { }) lib;
in
lib.evalModules {
  modules = [
    {
      options.foo = lib.mkOption {
        type = lib.types.submoduleWith { modules = [ ]; };
      };
    }
    {
      config.foo.options.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
    { foo.bar = "bar"; }
  ];
}
```
one can write:
```nix
let
  inherit (import <nixpkgs> { }) lib;
in
lib.evalModules {
  modules = [
    {
      options.foo = lib.mkOption {
        type = lib.types.submoduleWith { modules = [ ]; };
      };
    }
    {
      options.foo.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
    { foo.bar = "bar"; }
  ];
}
```
The same should be done for deferred modules. I.e., instead of writing:
```nix
let
  inherit (import <nixpkgs> { }) lib;
in
lib.evalModules {
  modules = [
    ({ config, ... }: {
      options.final = lib.mkOption { type = lib.types.submodule { imports = [ config.foo ]; }; };
    })
    {
      options.foo = lib.mkOption {
        type = lib.types.deferredModule;
      };
    }
    {
      config.foo.options.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
    { foo.bar = "bar"; }
  ];
}
```
it should be possible to write:
```nix
let
  inherit (import <nixpkgs> { }) lib;
in
lib.evalModules {
  modules = [
    ({ config, ... }: {
      options.final = lib.mkOption { type = lib.types.submodule { imports = [ config.foo ]; }; };
    })
    {
      options.foo = lib.mkOption {
        type = lib.types.deferredModule;
      };
    }
    {
      options.foo.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
    { foo.bar = "bar"; }
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540291
