From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stremio-linux-shell: Unable to build 1.0.0-beta.13
Date: Tue, 24 Mar 2026 11:44:01 +0000
Message-ID: <503024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503024
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Getting the following error when attempting to build
```console
error: Cannot build '/nix/store/3ghsdrv2sfdm1z7g5ippqw9c44phwv16-stremio-linux-shell-1.0.0-beta.13.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/y68jh9529jbydfs0nfr6srgfi6h2vd3i-stremio-linux-shell-1.0.0-beta.13
       Last 14 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/cb6125pws1142nv0wpniwz422h9ndcmp-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > applying patch /nix/store/1j6dwi75q57gp9hyf4lsr4ggik1q4flb-allow-local-network-access.patch
       > patching file src/webview/app/mod.rs
       > applying patch /nix/store/jxg3wc9jic28cryv1q96s29p50h9n4wl-fix-getshaderinfolog-call.patch
       > patching file src/shared/renderer/utils.rs
       > applying patch /nix/store/xgf1780qcifmsm7svvrxrxa8ka829vi0-better-server-path.patch
       > patching file src/config.rs
       > substituteInPlace called without any files to operate on (files must come before options!)
       For full logs, run:
         nix log /nix/store/3ghsdrv2sfdm1z7g5ippqw9c44phwv16-stremio-linux-shell-1.0.0-beta.13.drv
```

### Steps to reproduce
```nix
{
    home-manager.users.beatlink =
        { pkgs, ... }:
        {
            home = {
                packages = [ pkgs.stremio-linux-shell ];
                persistence."/Storage/Apps/Fun/Stremio" = {
                    directories = [
                        ".cache/Smart Code ltd"
                        ".config/Smart Code ltd"
                        ".local/share/Smart Code ltd"
                        ".local/share/stremio"
                        ".stremio-server"
                    ];

                };
            };
        };
}
```

### Expected behaviour

Stremio should build

### Screenshots

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cb6125pws1142nv0wpniwz422h9ndcmp-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/1j6dwi75q57gp9hyf4lsr4ggik1q4flb-allow-local-network-access.patch
patching file src/webview/app/mod.rs
applying patch /nix/store/jxg3wc9jic28cryv1q96s29p50h9n4wl-fix-getshaderinfolog-call.patch
patching file src/shared/renderer/utils.rs
applying patch /nix/store/xgf1780qcifmsm7svvrxrxa8ka829vi0-better-server-path.patch
patching file src/config.rs
substituteInPlace called without any files to operate on (files must come before options!)

```

### Additional context

Attempting to install via home manager but also fails when using environment.systemPackages

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`


### Notify maintainers

@thunze @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503024
