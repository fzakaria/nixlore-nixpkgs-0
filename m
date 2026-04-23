From: "choeffer" <choeffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.azure-cli: Wrapper script prevents discovery of declaratively installed extensions
Date: Thu, 23 Apr 2026 08:04:12 +0000
Message-ID: <512671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512671
X-GitHub-Login: choeffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The wrapper script generated for `pkgs.azure-cli` hardcodes its `PYTHONPATH`, which prevents it from discovering any `azure-cli-extensions.*` packages that are also present in the environment. This makes it impossible to declaratively manage Azure CLI extensions in a Nix environment.

This also breaks https://github.com/jetify-com/devbox/issues/2824

### Steps to reproduce

1.  Create a `shell.nix` file with the following content:

    ```nix
    { pkgs ? import <nixpkgs> {} }:

    pkgs.mkShell {
      buildInputs = [
        pkgs.azure-cli
        pkgs.azure-cli-extensions.log-analytics-solution
      ];
    }
    ```
2.  Enter the environment:
    ```bash
    nix-shell
    ```
3.  Attempt to list the installed extensions:
    ```bash
    az extension list
    ```
### Expected behaviour

The `az extension list` command should discover and list the `log-analytics-solution` package from the Nix environment.

Actual behavior:

The command returns an empty list.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Inspecting the `azure-cli` wrapper script (`cat $(which az)`) reveals the root cause. The script explicitly overwrites the environment's `PYTHONPATH`:
```bash
#! /nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash -e
# ...
export PYTHONPATH='...' # A very long, hardcoded path of azure-cli's dependencies
exec -a "$0" "/nix/store/qhakin6b66d0bphd7mqcrsas7byzlrgs-python3.13-azure-cli-2.84.0/bin/.az-wrapped_"  "$@"
```
This hardcoded `PYTHONPATH` does not (and cannot) include the path to `pkgs.azure-cli-extensions.log-analytics-solution`, so the extension is never found by the Azure CLI's `site-packages` discovery mechanism.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.17.3) 2.33.3`
 - nixpkgs: `/nix/store/i2gsp87gqp16whm9mw0ybk9n84zir01x-source`

### Notify maintainers

@katexochen @ulrikstrid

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512671
