From: "RaphaelTarita" <RaphaelTarita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: muse-sounds-manager: hash mismatch in fixed-output derivation
Date: Mon, 02 Nov 2026 14:53:44 +0000
Message-ID: <582267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582267
X-GitHub-Login: RaphaelTarita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The package `muse-sounds-manager` seems to have the wrong hash associated, blocking it from updating.

### Steps to reproduce

NixOS config:

```nix
{ pkgs, ... }:
# ...
{
  environment.systemPackages = with pkgs; [
    # ...
    muse-sounds-manager
    # ...
  ];
}
```

execute `nixos-rebuild switch`, hash mismatch is hit.


### Minimal reproducer

```nix

```

### Expected behaviour

`muse-sounds-manager` is installable and the hash matches

### Screenshots

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/9y83pjs2hiz3ffqfrqidphma53jr16b4-Muse_Sounds_Manager_x64.tar.gz.drv':
         specified: sha256-fjdurAqOaiw8qUYm7oO8txHCKrrGSvvnmAxLU84IgSw=
            got:    sha256-VcLBXpLDk90yd0j9NIzBOXXAciSLWP9y5X51L2/9W4A=
error: Cannot build '/nix/store/51rmbs7dwc1fhlcbkpa4fgjg9xj240y2-muse-sounds-manager-2.1.1.912.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yb8mv8wgqfllldfis1g0sg21z7ahdr97-muse-sounds-manager-2.1.1.912
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.12400.da6dc0e7b260`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/23sy20ng3q5iapj7lgajlancmlfr7a50-nixos-26.05/nixos`

### Notify maintainers

@sarunint 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582267
