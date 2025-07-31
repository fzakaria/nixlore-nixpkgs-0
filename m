From: "girlpunk" <girlpunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: Files called `manifest.json` other than the Home Assistant component manifest are attempted to be checked
Date: Thu, 31 Jul 2025 09:18:12 +0000
Message-ID: <429790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429790
X-GitHub-Login: girlpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When adding a custom component for Home Assistant that has files called `manifest.json` that are not a Home Assistant component manifest, buildHomeAssistantComponent will read these other files and look for a non-existant `domain` attribute. This causes the build to fail with a KeyError.

### Steps to reproduce
```nix
# hacs.nix
{
  lib,
  fetchzip,
  buildHomeAssistantComponent,
  home-assistant,
}:
let
  version = "2.0.5";
in
buildHomeAssistantComponent rec {
  owner = "ludeeus";
  domain = "hacs";
  inherit version;

  src = fetchzip {
    url = "https://github.com/hacs/integration/releases/download/${version}/hacs.zip";
    stripRoot = false;
    hash = "sha256-iMomioxH7Iydy+bzJDbZxt6BX31UkCvqhXrxYFQV8Gw=";
  };

  dependencies = with home-assistant.python.pkgs; [
    aiogithubapi
  ];
}
```
```nix
# NixOS Configuration
_: {
  services = {
    home-assistant = {
      enable = true;
      customComponents = [
        (pkgs.callPackage ./hacs.nix { })
      ];
    };
  };
}
```
### Expected behaviour

Only Home Assistant component manifest files should be checked.

### Screenshots

_No response_

### Relevant log output
```console
Executing manifestCheckPhase
Checking manifests ./hacs_frontend/frontend_latest/manifest.json ./hacs_frontend/frontend_es5/manifest.json ./manifest.json
Traceback (most recent call last):
  File "/nix/store/xl4480k8sbs1x9jnbkna6d4c49zqzwh3-check_manifest.py", line 87, in <module>
    main(args)
    ~~~~^^^^^^
  File "/nix/store/xl4480k8sbs1x9jnbkna6d4c49zqzwh3-check_manifest.py", line 69, in main
    ok &= any(check_derivation_name(manifest) for manifest in manifests)
          ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xl4480k8sbs1x9jnbkna6d4c49zqzwh3-check_manifest.py", line 69, in <genexpr>
    ok &= any(check_derivation_name(manifest) for manifest in manifests)
              ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/xl4480k8sbs1x9jnbkna6d4c49zqzwh3-check_manifest.py", line 20, in check_derivation_name
    manifest_domain = manifest["domain"]
                      ~~~~~~~~^^^^^^^^^^
KeyError: 'domain'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSU@mweinelt

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429790
