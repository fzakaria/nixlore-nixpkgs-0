From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot add typing for an omittable ("undefinable") setting with the nix module system
Date: Wed, 16 Sep 2026 17:39:14 +0000
Message-ID: <563975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563975
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## null vs omitted

Some configuration formats have both `null` and omitted ("undefined"). For example, in JSON, these 2 config files are not the same:

`foo-is-null.json`:
```json
{
  "foo": null
}
```
`foo-is-omitted.json`:
```json
{}
```
Applications consuming such a configuration might treat the above differently. Perhaps `foo` is allowed to be omitted ("undefined"), but if set, must be set to a string, and `null` is not a string. This is quite common with `toml`, which does not have a `null`, but does allow for omitting settings: https://github.com/toml-lang/toml/issues/30.

## Cannot represent this with the nix module system

Here's a module that tries to represent the above json schema:

omittable-setting-example.nix
```nix
{ mkFooOption }:
let
  pkgs = import <nixpkgs> { };

  configFormat = pkgs.formats.json { };

  fooModule =
    { lib, ... }:
    {
      options.settings = lib.mkOption {
        type = lib.types.submodule {

          freeformType = configFormat.type;

          # This setting is omittable (it *may* be omitted
          # entirely from the generated JSON).
          options =
            if mkFooOption then
              {
                foo = lib.mkOption {
                  type = lib.types.nullOr lib.types.str;
                  # Intentionally not setting a default, as this is supposed to
                  # be omitted if not set to anything.
                };
              }
            else
              { };
        };
      };
    };

  fooNull = pkgs.lib.evalModules {
    modules = [
      fooModule
      {
        settings.foo = null;
      }
    ];
  };
  fooNullJson = configFormat.generate "foo-is-null.json" fooNull.config.settings;

  fooOmitted = pkgs.lib.evalModules {
    modules = [ fooModule ];
  };
  fooOmittedJson = configFormat.generate "foo-is-omitted.json" fooOmitted.config.settings;
in
''
  foo-is-null.json:
  ${builtins.readFile fooNullJson}

  foo-is-omitted.json:
  ${builtins.readFile fooOmittedJson}
''
```
If you make the `foo` option, then it's impossible to omit the `foo` key:
```console
$ nix-instantiate --eval ./omittable-setting-example.nix --raw --arg mkFooOption true
foo-is-null.json:
{
  "foo": null
}

foo-is-omitted.json:
{
  "foo": null
}
```
Whereas if you do not make the `foo` option, you can represent an omitted `foo` key, but we lose the documentation and type checking it would provide:
```console
$ nix-instantiate --eval ./omittable-setting-example.nix --raw --arg mkFooOption false
foo-is-null.json:
{
  "foo": null
}

foo-is-omitted.json:
{}
```
## Prior discussions

This has been reported before:

- "There doesn't seem to be any way to define typing for an optional setting" -[@D4ndellion](https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-707935347)
- "Good question. @infinisil can we bug you for some advice on how you can remove values from a settings option?" -[@aanderse
](https://github.com/NixOS/nixpkgs/issues/97616#issuecomment-695794692)

The advice seems to be to make omittable options nullable (https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-713135375, https://github.com/NixOS/nixpkgs/issues/97616#issuecomment-695794692), and then filter out nulls before serializing. For `toml`, this is a solution with no drawbacks (as TOML doesn't support `null`), but for other formats such as `json` or `ini`, it makes certain configuration unrepresentable in the module system ([pointed out by @infinisil here](https://github.com/NixOS/nixpkgs/issues/97616#issuecomment-695794692i)).

There's also this PR which never landed, which seems like it would solve this issue: https://github.com/NixOS/nixpkgs/pull/63553 ("lib/modules: add mkUnset, mkOverrideUnset").

## In the wild

I suspect there are more examples than this. I haven't looked terribly hard:

- The `kache` module filters out nulls in order to represent omitted settings: <https://github.com/kunobi-ninja/kache/blob/f326c84c08f107bd4e3fdeaba647d088e5531583/packaging/nix/module.nix#L14-L18>
- I ran into this recently when trying to add support for `treefmt`'s [`stdin-options`](https://treefmt.com/latest/getting-started/configure/#stdin-options) to treefmt-nix (https://github.com/numtide/treefmt-nix/pull/532), which is something that must be omitted if the formatter does not support stdin mode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563975
