From: "rekyuu" <rekyuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: decklink
Date: Fri, 12 Sep 2025 14:48:26 +0000
Message-ID: <442393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442393
X-GitHub-Login: rekyuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

```sh
rekyuu@ikuyo .config/nix » nix flake update            
warning: updating lock file '"/home/rekyuu/.config/nix/flake.lock"':
• Updated input 'aagl':
    'github:ezKEa/aagl-gtk-on-nix/54a4b637307e7417e56fa03cdf5f47d2998556f7?narHash=sha256-uAjnwibgcxpfZwghLqOyu9LebhEktrLw96vXIcxTgzs%3D' (2025-08-07)
  → 'github:ezKEa/aagl-gtk-on-nix/2bb9e308f1317ed9b302712d943a557d99f0790e?narHash=sha256-4ubz6HcK7TBo%2BHe8DVoXSwzSPs5rXN3AsdHmFgEOfcU%3D' (2025-08-19)
• Updated input 'home-manager':
    'github:nix-community/home-manager/fc3add429f21450359369af74c2375cb34a2d204?narHash=sha256-oV695RvbAE4%2BR9pcsT9shmp6zE/%2BIZe6evHWX63f2Qg%3D' (2025-07-27)
  → 'github:nix-community/home-manager/07fc025fe10487dd80f2ec694f1cd790e752d0e8?narHash=sha256-Xd1vOeY9ccDf5VtVK12yM0FS6qqvfUop8UQlxEB%2BgTQ%3D' (2025-08-31)
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/ce01daebf8489ba97bd1609d185ea276efdeb121?narHash=sha256-1ziydHSiDuSnaiPzCQh1mRFBsM2d2yRX9I%2B5OPGEmIE%3D' (2025-08-04)
  → 'github:nixos/nixpkgs/8cd5ce828d5d1d16feff37340171a98fc3bf6526?narHash=sha256-mCxPABZ6jRjUQx3bPP4vjA68ETbPLNz9V2pk9tO7pRQ%3D' (2025-09-10)
• Updated input 'nixpkgs-unstable':
    'github:nixos/nixpkgs/a683adc19ff5228af548c6539dbc3440509bfed3?narHash=sha256-fbnmAwTQkuXHKBlcL5Nq1sMAzd3GFqCOQgEQw6Hy0Ak%3D' (2025-08-05)
  → 'github:nixos/nixpkgs/ad4e6dd68c30bc8bd1860a27bc6f0c485bd7f3b6?narHash=sha256-Lh9QoMzTjY/O4LqNwcm6s/WSYStDmCH6f3V/izwlkHc%3D' (2025-09-12)
• Updated input 'nur':
    'github:nix-community/NUR/6e608177a657d8e2ffb583c6e1b1ada201f9473d?narHash=sha256-XmH0AFQ1b%2BmbQV/R7dnpYPsWOrsJF6vynrLjFkbEmxU%3D' (2025-08-07)
  → 'github:nix-community/NUR/9a51a51a77903d4b673e1de1a8e674b2ea0fcc3a?narHash=sha256-eTh0CXrxwGUBv5Eq0yaLpf6/OThvs2OrxxlJ6DGN7Ug%3D' (2025-09-12)
rekyuu@ikuyo .config/nix » sudo nixos-rebuild boot --flake .#ikuyo
warning: Git tree '/home/rekyuu/.config/nix' is dirty
building the system configuration...
warning: Git tree '/home/rekyuu/.config/nix' is dirty
evaluation warning: rekyuu profile: You have set either `nixpkgs.config` or `nixpkgs.overlays` while using `home-manager.useGlobalPkgs`.
                    This will soon not be possible. Please remove all `nixpkgs` options when using `home-manager.useGlobalPkgs`.
error: builder for '/nix/store/mdp6ffk50286rxg0x4r737bk92aqgkrv-01-update-makefiles.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://aur.archlinux.org/cgit/aur.git/plain/01-update-makefiles.patch?h=decklink
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download 01-update-makefiles from any mirror
       For full logs, run:
         nix log /nix/store/mdp6ffk50286rxg0x4r737bk92aqgkrv-01-update-makefiles.drv
error: 1 dependencies of derivation '/nix/store/wfzrq6557rgdjfvi1w6047dcj7hisfcl-decklink-14.4.1a4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p9zhgji9avaggpsr0bw75fzrp2h1q4sc-linux-zen-6.16.5-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4pxxl99fpppkqy3dav1iyldwq12q6z0k-nixos-system-ikuyo-25.05.20250910.8cd5ce8.drv' failed to build
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Unable to find Hydra build, site is currently 500ing on search.
```

### Additional context

NixOS config repo (failing build is NOT committed): https://github.com/rekyuu/nix-configs/blob/main/hosts/ikuyo/configuration.nix#L42

### System metadata

```sh
rekyuu@ikuyo ~ » nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.47 MiB download, 8.72 MiB unpacked):
  /nix/store/v5skl3bspzhm2y13vcxcrw8w29g6phi0-file-5.45
  /nix/store/kbkh5q57h5crz1mjr2qiayq4xdi6sxhl-gnu-config-2024-01-01
  /nix/store/0flj33q30lmzdjagwjqh964qmiyklww2-patchelf-0.15.0
  /nix/store/qjjpd1310d6qi63pdmjigykcznfi3n4y-stdenv-linux
  /nix/store/y0mnc83lrdgll8bg6qll7lcbkhrr7b84-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/kbkh5q57h5crz1mjr2qiayq4xdi6sxhl-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/v5skl3bspzhm2y13vcxcrw8w29g6phi0-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/0flj33q30lmzdjagwjqh964qmiyklww2-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y0mnc83lrdgll8bg6qll7lcbkhrr7b84-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qjjpd1310d6qi63pdmjigykcznfi3n4y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8-zen1, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`
```

### Notify maintainers

@Naxdy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442393
