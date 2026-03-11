From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.types.addCheck is broken on types implementing substSubModules
Date: Wed, 11 Mar 2026 15:22:38 +0000
Message-ID: <498911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498911
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
  inherit (import <nixpkgs/lib>) types evalModules mkOption;

  addFailingCheck = t: types.addCheck t (v: throw "Always fails. No value allowed.");

  eval = evalModules {
    modules = [
      {
        options.foo = mkOption {
          type = addFailingCheck (types.submodule {});
          default = {};
        };
      }
    ];
  };
in eval.config.foo
```
does not throw. Also affects `types.attrsOf (types.submodule {})` and `types.listOf (types.submodule {})`.

The cause is this function:
https://github.com/NixOS/nixpkgs/blob/36246f0b4005c809c34cfd2f52b45dc8a2413168/lib/modules.nix#L1437-L1446

It's deleting the check when it overwrites the option's `type` with the output of `type.substSubModules`.

This is a distinct issue from #396021, and probably easier to solve. Recursively reintroducing the check in the output of `substSubModules` should do the trick?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498911
