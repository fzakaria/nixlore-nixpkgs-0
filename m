From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.paddlex and python312Packages.paddleocr: Fails to import
Date: Sun, 23 Nov 2025 10:18:03 +0000
Message-ID: <464218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464218
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `paddlex` Python module fails to import because of a missing dependency: `modelscope`. `modelscope` is not packaged in Nixpkgs and appears as a removed dependency in the Nix package for `paddlex`. This results in a runtime error when importing `paddlex` and makes not only `paddlex` unusable, but also other packages/modules that depend on it, such as `paddleocr` (python312Packages.paddleocr). I discovered the issue while trying to use `paddleocr` in a script. This is a Nix issue, not an issue with the Python package itself - when installed with pip in a conda environment.

### Steps to reproduce

1. Use the following flake with `nix develop`:
```Nix
{
  description = "Minimal working example";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };
  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          (python312.withPackages (
            ps: with ps; [
              paddleocr
              paddlex
            ]
          ))
        ];
      };
    };
}
```
2. In the devshell, run `python -c "import paddlex"`, or, alternatively, use
```Python
import paddlex
```
in a Python script and run it.

### Expected behaviour

The expected behavior is that the `paddlex` module and modules that depend on it import without errors.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/r5a7l9jwindavfgz7nxb1gz6nyrdgv7y-python3-3.12.12-env/lib/python3.12/site-packages/paddlex/__init__.py", line 49, in <module>
    from .inference import create_pipeline, create_predictor
  File "/nix/store/r5a7l9jwindavfgz7nxb1gz6nyrdgv7y-python3-3.12.12-env/lib/python3.12/site-packages/paddlex/inference/__init__.py", line 16, in <module>
    from .models import create_predictor
  File "/nix/store/r5a7l9jwindavfgz7nxb1gz6nyrdgv7y-python3-3.12.12-env/lib/python3.12/site-packages/paddlex/inference/models/__init__.py", line 22, in <module>
    from ..utils.official_models import official_models
  File "/nix/store/r5a7l9jwindavfgz7nxb1gz6nyrdgv7y-python3-3.12.12-env/lib/python3.12/site-packages/paddlex/inference/utils/official_models.py", line 25, in <module>
    import modelscope
ModuleNotFoundError: No module named 'modelscope'
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`

### Notify maintainers

@happysalada
Note: there are no maintainers for the paddlex package. I am willing to become a maintainer for it.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/464218
