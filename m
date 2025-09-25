From: "thomasqueirozb" <thomasqueirozb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: albert
Date: Thu, 25 Sep 2025 02:48:45 +0000
Message-ID: <445929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445929
X-GitHub-Login: thomasqueirozb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

nix-shell -p albert

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Hydra gave me a 500 when I tried https://hydra.nixos.org/search?query=albert

### Relevant log output

```console
...
Cloning into '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/mpris'...
fatal: could not read Username for 'https://github.com': No such device or address
fatal: clone of 'https://github.com/albertlauncher/albert-plugin-mpris.git' into submodule path '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/mpris' failed
Failed to clone 'plugins/mpris' a second time, aborting
error: builder for '/nix/store/n73nvkhxci8qhpac2j70wcrlyl06nrp5-source.drv' failed with exit code 1;
       last 25 log lines:
       > remote: Total 33 (delta 1), reused 16 (delta 0), pack-reused 0 (from 0)
       > Receiving objects: 100% (33/33), 25.85 KiB | 2.87 MiB/s, done.
       > Resolving deltas: 100% (1/1), done.
       > Cloning into '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/vpn'...
       > remote: Enumerating objects: 24, done.
       > remote: Counting objects: 100% (24/24), done.
       > remote: Compressing objects: 100% (21/21), done.
       > remote: Total 24 (delta 3), reused 13 (delta 2), pack-reused 0 (from 0)
       > Receiving objects: 100% (24/24), 10.00 KiB | 10.00 MiB/s, done.
       > Resolving deltas: 100% (3/3), done.
       > Cloning into '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/widgetsboxmodel-qss'...
       > remote: Enumerating objects: 81, done.
       > remote: Counting objects: 100% (81/81), done.
       > remote: Compressing objects: 100% (40/40), done.
       > remote: Total 81 (delta 45), reused 59 (delta 41), pack-reused 0 (from 0)
       > Receiving objects: 100% (81/81), 39.29 KiB | 1.12 MiB/s, done.
       > Resolving deltas: 100% (45/45), done.
       > Cloning into '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/mpris'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: clone of 'https://github.com/albertlauncher/albert-plugin-mpris.git' into submodule path '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/mpris' failed
       > Failed to clone 'plugins/mpris'. Retry scheduled
       > Cloning into '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/mpris'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: clone of 'https://github.com/albertlauncher/albert-plugin-mpris.git' into submodule path '/nix/store/jx1gmxqryj8g97iyaia84m8bshssnh8g-source/plugins/mpris' failed
       > Failed to clone 'plugins/mpris' a second time, aborting
       For full logs, run:
         nix-store -l /nix/store/n73nvkhxci8qhpac2j70wcrlyl06nrp5-source.drv
error: 1 dependencies of derivation '/nix/store/m7fpv8vira3s1lvj468jpipy2f7345h7-albert-0.27.8.drv' failed to build
```

### Additional context

https://github.com/albertlauncher/albert/commit/ec8ddd30e754dbc25aa5f04f588fed132da5be8b

Seems like https://github.com/albertlauncher/albert-plugin-mpris.git was completely deleted making the current build fail due to [fetchSubmodules = true](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/al/albert/package.nix#L24)

This is not an issue on unstable since it is using v0.32.1

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.94, NixOS, 25.05 (Warbler), 25.05.810308.d1d883129b19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(thomas): `"nixpkgs-unstable"`
 - channels(root): `"nixos-25.05, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/010n2nhjd2br6620k1pc6dwva05hdzzz-nixos-25.05/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445929
