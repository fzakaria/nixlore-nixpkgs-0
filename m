From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: overlaying `texlive.pkgs.<bin package>` with a replacement that forces the original's outPath causes infinite recursion
Date: Mon, 02 Nov 2026 14:48:38 +0000
Message-ID: <582266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582266
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Texlive binary packages in `pkgs/tools/typesetting/tex/texlive/bin.nix` take their `version` from the final package set, for example:

```nix
# https://github.com/NixOS/nixpkgs/blob/ea56cbf56cd3b916a74f4dd572fe89a8813f1e1b/pkgs/tools/typesetting/tex/texlive/bin.nix#L541-L542
pname = "chktex";
inherit (texlive.pkgs.chktex) version;
```

Because `texlive` here is the final (overlaid) set, replacing `texlive.pkgs.chktex` with something that needs the *original* derivation's `outPath` (for example a wrapper that interpolates `"${original}/bin/chktex"` while being built) gives:

```
error: infinite recursion encountered
```

The trace ends at `bin.nix` (`inherit (texlive.pkgs.chktex) version`) and gives no hint that the replacement is part of the cycle.

I'm filing this as an enhancement request. The overlay semantics are standard, but the pattern makes a reasonable overlay unexpectedly fragile.

### Steps to reproduce

With the minimal reproducer from below, evaluate `chktex`'s version:
```
$ nix eval .#texlive.pkgs.chktex.version
```

If you remove `builtins.seq orig.outPath` from the minimal reproducer, the overlay is purely lazy and the evaluation returns `"1.7.10"`.

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/0bb2eedc20e4739f29e8045034f2828ad7054f8f";

  outputs =
    { nixpkgs, self, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      overlays.default = final: prev: {
        texlive = prev.texlive // {
          pkgs = prev.texlive.pkgs // {
            chktex =
              let
                orig = prev.texlive.pkgs.chktex;
              in
              # Stand-in for a wrapper that needs "${orig}/bin/chktex" at eval time.
              builtins.seq orig.outPath (prev.runCommand "chktex-wrapped" { version = "1.7.10"; } "mkdir $out");
          };
        };
      };
      legacyPackages.${system} = pkgs.extend self.overlays.default;
    };
}
```

### Expected behaviour

Also with the strict overlay, `texlive.pkgs.chktex.version` evaluates to `"1.7.10"`.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'seq' builtin
         at /nix/store/bkali62dc4pjs9rnqwj3rk3rfnpc28an-source/flake.nix:19:15:
           18|               # Stand-in for a wrapper that needs "${orig}/bin/chktex" at eval time.
           19|               builtins.seq orig.outPath (prev.runCommand "chktex-wrapped" { version = "1.7.10"; } "mkdir $out");
             |               ^
           20|           };

       … while evaluating the attribute 'outPath'
         at «github:NixOS/nixpkgs/0bb2eedc20e4739f29e8045034f2828ad7054f8f»/lib/customisation.nix:423:11:
          422|             drv.drvPath;
          423|           outPath =
             |           ^
          424|             assert condition;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /nix/store/bkali62dc4pjs9rnqwj3rk3rfnpc28an-source/flake.nix:14:13:
           13|           pkgs = prev.texlive.pkgs // {
           14|             chktex =
             |             ^
           15|               let
```

### Additional context

AFAIK, the dependency cycle is:
```
final.texlive.pkgs.chktex
  -> forces orig.outPath
  -> derivationStrict of original TeX Live chktex
  -> its buildInputs/outputDrvs include bin.chktex
  -> bin.chktex name needs version
  -> bin.nix: inherit (texlive.pkgs.chktex) version
  -> final.texlive.pkgs.chktex
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`



### Notify maintainers

@xworld21

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582266
