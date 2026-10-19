From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli: evaluation fails because Fabric is marked broken with Invoke >=3
Date: Mon, 19 Oct 2026 13:08:00 +0000
Message-ID: <575989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575989
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

Unstable (26.11), revision `0d927ee3b4dfd77e453f28d6289e58d55136975b`.

## Describe the bug

Evaluating `azure-cli.drvPath` fails because its dependency `python3.14-fabric-3.2.3` is marked broken when used with Invoke >=3. The failure happens before a build starts.

Reproduced with empty package configuration and no overlays, targeting both `aarch64-darwin` and `x86_64-linux` from a macOS host.

## Steps to reproduce

1. 

   ```sh
   nix-instantiate --eval --strict --expr '
     let
       src = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/0d927ee3b4dfd77e453f28d6289e58d55136975b.tar.gz";
     in
       (import src {
         system = "aarch64-darwin";
         config = {};
         overlays = [];
       }).azure-cli.drvPath
   '
   ```

2. The command exits with status 1 and the Fabric broken-package error below.

## Minimal reproducer

The revision-pinned command above 

## Expected behaviour

`azure-cli.drvPath` evaluates successfully 

## Screenshots

NA

## Relevant log output

```console
error:
       … while evaluating the attribute 'azure-cli.drvPath'
       … while evaluating derivation 'python3.14-azure-cli-2.91.0'
       … while evaluating attribute 'postFixup' of derivation 'python3.14-azure-cli-2.91.0'

       error: Refusing to evaluate package 'python3.14-fabric-3.2.3' in /nix/store/lb8jpds0v3xqy1kbxiviha1mwlkzixp3-source/pkgs/development/python-modules/fabric/default.nix:73 because it has problems:
       - broken: This package is broken.

       note: trace involved the following derivations:
       derivation 'python3.14-azure-cli-2.91.0'
```

## Additional context

The nixpkgs revision `c3f15ff4df34` defines Invoke 2.2.1. The affected candidate defines Invoke 3.0.3.

These commits were included in the Python updates PR [#554025](https://github.com/NixOS/nixpkgs/pull/554025):

- [python3Packages.invoke: 2.2.1 -> 3.0.3](https://github.com/NixOS/nixpkgs/commit/c1aaa60ea5f49acc2fcec79d2a04eb19b47b9f67).
- [python3Packages.fabric: missing support for invoke >= 3](https://github.com/NixOS/nixpkgs/commit/2cc89a78d143bed2978ed8a649a5d912e81943bd), which adds `broken = lib.versionAtLeast invoke.version "3"`.

[fabric/fabric#2376](https://github.com/fabric/fabric/issues/2376) compat discussion.

AI assistance: Codex helped investigate the dependency change, run the reproductions, and draft this report. I've reviewed and made edits as needed.

## System metadata

Collected using `nix-shell -I nixpkgs=/nix/store/lb8jpds0v3xqy1kbxiviha1mwlkzixp3-source -p nix-info --run 'nix-info -m'`:

```text
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: $HOME/.config/nix/nix.conf:$HOME/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p8gw1k33bq9y1s132k0ifwnwxf41qqwc-lix-2.95.4/share`
 - nixpkgs: `/nix/store/wc6z3sn75c3rv7xkvk59h7w7556hynkn-source`
```

## Notify maintainers

@katexochen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

## I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue, based on the searches described above.
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

## Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575989
