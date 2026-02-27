From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to enter devcontainer
Date: Fri, 27 Feb 2026 03:56:56 +0000
Message-ID: <494572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494572
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The base image contains `https://dl.yarnpkg.com/debian` apt repo, which now failed to update due to (likely) expired keyring:

```
 > [dev_containers_target_stage 5/5] RUN --mount=type=bind,from=dev_containers_feature_content_source,source=nix_0,target=/tmp/build-features-src/nix_0     cp -ar /tmp/build-features-src/nix_0 /tmp/dev-container-features  && chmod -R 0755 /tmp/dev-container-features/nix_0  && cd /tmp/dev-container-features/nix_0  && chmod +x ./devcontainer-features-install.sh  && ./devcontainer-features-install.sh  && rm -rf /tmp/dev-container-features/nix_0:
0.125 ===========================================================================
0.125 Feature       : Nix Package Manager
0.125 Description   : Installs the Nix package manager and optionally a set of packages.
0.125 Id            : ghcr.io/devcontainers/features/nix
0.125 Version       : 1.3.1
0.125 Documentation : https://github.com/devcontainers/features/tree/main/src/nix
0.125 Options       :
0.125     VERSION="latest"
0.125     MULTIUSER="false"
0.125     PACKAGES="nixpkgs.nixd,nixpkgs.nixfmt"
0.125     USEATTRIBUTEPATH="true"
0.125     FLAKEURI=""
0.125     EXTRANIXCONFIG="experimental-features = nix-command flakes,sandbox = true"
0.125 ===========================================================================
0.915 Get:2 https://dl.yarnpkg.com/debian stable InRelease
1.046 Err:2 https://dl.yarnpkg.com/debian stable InRelease
1.046   The following signatures couldn't be verified because the public key is not available: NO_PUBKEY 62D54FD4003F6525
1.218 Get:3 http://archive.ubuntu.com/ubuntu focal InRelease [265 kB]
1.388 Get:4 https://repo.anaconda.com/pkgs/misc/debrepo/conda stable InRelease [3961 B]
1.487 Get:5 https://packages.microsoft.com/repos/microsoft-ubuntu-focal-prod focal InRelease [3632 B]
1.595 Get:6 https://repo.anaconda.com/pkgs/misc/debrepo/conda stable/main amd64 Packages [4557 B]
1.915 Get:1 https://packagecloud.io/github/git-lfs/ubuntu focal InRelease [29.1 kB]
2.310 Get:7 https://packages.microsoft.com/repos/microsoft-ubuntu-focal-prod focal/main all Packages [2938 B]
2.554 Get:8 http://security.ubuntu.com/ubuntu focal-security InRelease [128 kB]
2.880 Get:10 https://packages.microsoft.com/repos/microsoft-ubuntu-focal-prod focal/main amd64 Packages [436 kB]
3.031 Get:11 http://archive.ubuntu.com/ubuntu focal-updates InRelease [128 kB]
3.130 Get:9 https://packagecloud.io/github/git-lfs/ubuntu focal/main amd64 Packages [4064 B]
4.145 Get:12 http://security.ubuntu.com/ubuntu focal-security/main amd64 Packages [4432 kB]
4.180 Get:13 http://archive.ubuntu.com/ubuntu focal-backports InRelease [128 kB]
5.144 Get:14 http://archive.ubuntu.com/ubuntu focal/main amd64 Packages [1275 kB]
6.094 Get:15 http://archive.ubuntu.com/ubuntu focal/universe amd64 Packages [11.3 MB]
7.658 Get:16 http://security.ubuntu.com/ubuntu focal-security/restricted amd64 Packages [4801 kB]
10.04 Get:17 http://archive.ubuntu.com/ubuntu focal/restricted amd64 Packages [33.4 kB]
10.05 Get:18 http://archive.ubuntu.com/ubuntu focal/multiverse amd64 Packages [177 kB]
10.19 Get:19 http://archive.ubuntu.com/ubuntu focal-updates/multiverse amd64 Packages [36.8 kB]
10.19 Get:20 http://archive.ubuntu.com/ubuntu focal-updates/restricted amd64 Packages [4998 kB]
11.65 Get:21 http://security.ubuntu.com/ubuntu focal-security/multiverse amd64 Packages [33.1 kB]
12.12 Get:22 http://archive.ubuntu.com/ubuntu focal-updates/universe amd64 Packages [1599 kB]
12.38 Get:23 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 Packages [4920 kB]
12.38 Get:24 http://security.ubuntu.com/ubuntu focal-security/universe amd64 Packages [1308 kB]
14.30 Get:25 http://archive.ubuntu.com/ubuntu focal-backports/main amd64 Packages [55.2 kB]
14.30 Get:26 http://archive.ubuntu.com/ubuntu focal-backports/universe amd64 Packages [28.6 kB]
14.49 Reading package lists...
15.29 W: GPG error: https://dl.yarnpkg.com/debian stable InRelease: The following signatures couldn't be verified because the public key is not available: NO_PUBKEY 62D54FD4003F6525
15.29 E: The repository 'https://dl.yarnpkg.com/debian stable InRelease' is not signed.
15.29 ERROR: Feature "Nix Package Manager" (ghcr.io/devcontainers/features/nix) failed to install! Look at the documentation at https://github.com/devcontainers/features/tree/main/src/nix for help troubleshooting this error.
```

Updating to newer base image fixed the issue:

```
"image": "mcr.microsoft.com/devcontainers/universal:5-linux",
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494572
