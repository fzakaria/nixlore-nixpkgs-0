From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: an external use case of deprecated `lib.modules.applyModuleArgsIfFunction`
Date: Mon, 11 May 2026 16:58:32 +0000
Message-ID: <519074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519074
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using that function triggers the following warning, so I created this issue.

> evaluation warning: External use of `lib.modules.applyModuleArgsIfFunction` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/.

My external use case:

I build an application using `lib.evalModules`.
I create an option `features` as follows:
```nix
let
  inherit (lib) types;
in
{
  features = lib.mkOption {
    type = types.attrsOf (types.submodule {
      foo = lib.mkOption { ... };
      bar = lib.mkOption { ... };
    });
  };
}
```
I want my application to accept two kinds of modules:
- `m` is a "standard module" if `let m' = lib.modules.applyModuleArgsIfFunction "" m args; in m' ? config || m' ? options`
- `m` is a "simple module" otherwise

The motivation is to make it easier to write many "standard modules" of this form
```nix
{
  features.feature1 = {
    foo = ...;
    bar = ...;
  };
}
```
as "simple modules"
```nix
{
  foo = ...;
  bar = ...;
}
```
This is very desirable because there are many modules of this form.

Here is how to import these two kinds of modules:
```nix
{ lib, ... }@moduleArgs:

let
  isStandardModule = m:
    let m' = lib.modules.applyModuleArgsIfFunction (toString m) m moduleArgs; # pos1
    in m' ? config || m' ? options;
  mkFeatureName = modulePath: <file name of modulePath>;
  mkModule = modulePath:
    if isStandardModule modulePath then
      modulePath
    else
      rec {
        config.features.${mkFeatureName modulePath} =
          lib.modules.applyModuleArgsIfFunction key (import modulePath) moduleArgs; # pos2
        key = toString modulePath;
        _file = toString modulePath;
      };
in
{
  imports = map mkModule [ ... ];
}
```
Note that `lib.modules.applyModuleArgsIfFunction` at `pos1` is necessary while its usage at `pos2` can be avoided.

Here is [real code][1] if you are interested.

[1]: https://github.com/jian-lin/nima/blob/a9c7768fdd03a4193c8d553c17ecd5c170997456/src/_import-features.nix#L6-L22

related: #197547
cc @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519074
