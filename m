From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stop using `lib.extendDerivation` when instantiating new derivations
Date: Thu, 21 May 2026 01:15:39 +0000
Message-ID: <522442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522442
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.extendDerivation` currently expects an already-instantiated derivation to be passed, which it then "extends" with some condition. However, this process duplicates a lot of the work done by `builtins.derivation` (defined [here](https://github.com/NixOS/nix/blob/master/src/libexpr/primops/derivation.nix)). It would be a lot more efficient to instead pass the uninstantiated `drvAttrs`, and create the final derivation attribute ourselves using `derivationStrict`. This would be notably meaningful for `stdenv.mkDerivation` and `derivationWithMeta` from minimal-bootstrap.

Here's what the "new" version of `extendDerivation` might look like, avoiding this duplication of effort:
```nix
let
  defaultOutputs = [ "out" ];
  newExtendDerivation =
    condition: passthru:
    drvAttrs@{
      outputs ? defaultOutputs,
      ...
    }:
    let
      strict = derivationStrict drvAttrs;
      commonAttrs =
        drvAttrs
        // (listToAttrs outputsList)
        // {
          inherit drvAttrs;
          type = "derivation";
          all = map (x: x.value) outputsList;
          drvPath =
            assert condition;
            strict.drvPath;
        }
        // passthru;

      outputsList = map (outputName: {
        name = outputName;
        value = commonAttrs // {
          inherit outputName;
          outputSpecified = true;
          outPath =
            assert condition;
            strict.${outputName};
          ${if passthru ? overrideAttrs then "overrideAttrs" else null} =
            f: (passthru.overrideAttrs f).${outputName};
        };
      }) outputs;
    in
    commonAttrs
    // rec {
      outPath =
        assert condition;
        strict.${outputName};
      outputName = head outputs;
    };
```
There's more room for optimization here - special-casing when the only output is `out` would likely be significant. But this simple "port" meaningfully improves the eval stats for `pkgs.firefox`:
```json
{
  "attrset": {
    "lookups": "-5.73%",
    "merges": "-13.39%",
    "mergeCopies": "-5.14%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-1.59%",
    "list": "-2.72%",
    "sets": "-4.71%",
    "symbols": null,
    "values": false,
    "total": "-4.43%"
  },
  "speed": {
    "primops": "-5.2%",
    "functionCalls": "-2.06%",
    "thunksMade": "-3.64%",
    "thunksAvoided": "-2.89%"
  }
}
```
The question is: how should we handle this change? Because the current form of `extendDerivation` does actually have a purpose - when you have an existing derivation, and aren't just creating a new one. `buildPythonPackage` uses it in this way:
```nix
  transformDrv =
    let
      # Workaround to make the `lib.extendDerivation`-based disabled functionality
      # respect `<pkg>.overrideAttrs`
      # It doesn't cover `<pkg>.<output>.overrideAttrs`.
      disablePythonPackage =
        drv:
        extendDerivation (
          drv.disabled
          -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
        ) { } drv
        // {
          overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
        };
    in
    drv: disablePythonPackage (toPythonModule drv);
```
However, @emilazy noted that this could instead use `meta.problems`. There are a few other uses of `extendDerivation` in tree, but I think they could all be similarly ported.

Here are the options as I see them, in order of scope:
1. Fully deprecate the current `extendDerivation` function. All current users should either use the above function (likely with a new name) for derivation instantiation, or migrate to using `meta.problems` for existing derivations.
2. Keep `extendDerivation` around, but add a new lib function for derivation instantation specifically. Migrate `mkDerivation` and `derivationWithMeta` to use this new function.
3. Just define this new function locally inside `stdenv/make-derivation.nix`. This prevents us from gaining performance in minimal bootstrapping or future users of `extendDerivation`, but it means not messing with lib at all.

I'm putting this issue up for feedback from stdenv maintainers - which one sounds preferable? I'm happy to create patches for any of these - but I thought it'd be smarter to make an issue first before I commit to a design and get bikeshedded in review.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522442
