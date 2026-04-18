From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.mlogit: missing `effects()` function
Date: Sat, 18 Apr 2026 14:22:43 +0000
Message-ID: <511159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511159
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am using the `mlogit` library in R. Everything seems fine, except the `effects()` function described [in the documentation](https://cran.r-project.org/web/packages/mlogit/refman/mlogit.html#effects.mlogit) simply doesn't exist?! If I type `mlogit::` and tab, all other functions appear, but not the `effects` function. (`mlogit.effects` doesn't appear either.) Invoking the `effects` function after loading the library fails, as it uses the one from `stats`. It is missing in both the stable and unstable versions.

### Steps to reproduce

Using this flake:

```
{
  description = "A basic flake with a shell";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/25.11";
  inputs.systems.url = "github:nix-systems/default";
  inputs.flake-utils = {
    url = "github:numtide/flake-utils";
    inputs.systems.follows = "systems";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          nativeBuildInputs = [ pkgs.bashInteractive ];
          buildInputs = with pkgs; [
            R
            (with rPackages; [
              mlogit
            ])
          ];
        };
      }
    );
}
```

Enter an R session, type `mlogit::` and tab twice to see the list of available functions with the `effects` function missing.

### Expected behaviour

The function exists.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511159
