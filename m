From: "AIBlizzard" <325964303+AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] hermes: rename package, add hermes-kms virtual display driver
Date: Tue, 08 Sep 2026 13:22:53 +0000
Message-ID: <561261.patch.3f3b7527a54f@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/3f3b7527a54f57eed126eb74aa78b43f3ae965c3
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the package apollo to hermes to match the upstream project name
(MrOz59/Hermes), so nix-env -iA hermes, nixos-rebuild with
services.hermes, and the systemd unit name all match what the project
calls itself and what its .desktop files ship:

- pkgs/by-name/ap/apollo -> pkgs/by-name/he/hermes (auto-discovered as
  pkgs.hermes); apollo-cuda -> hermes-cuda
- nixos/modules/services/networking/apollo.nix -> hermes.nix
  (services.hermes), module-list + test registration renamed
- the executable is now bin/hermes: v0.6.0's CMake sets VERSION on the
  sunshine target, which would otherwise install sunshine-0.6.0 and
  break the packaged .desktop file, the systemd unit, and
  SUNSHINE_EXECUTABLE_PATH

Add hermes-kms (0.4.0, MIT), the KMS virtual display driver that
upstream uses for headless/virtual-screen capture:

- pkgs/os-specific/linux/hermes-kms (kernelModule, evdi-style
  registration in linux-kernels.nix, also exposed as hermes-kms in
  all-packages)
- services.hermes gains enableKms (install + modprobe of hermes-kms)

Verified on x86_64-linux: hermes 0.6.0 builds, bin/hermes runs
(--version/--help), the hermes-kms module builds against
linuxPackages_latest, and the NixOS module evals for all three
package variants (hermes, hermes-cuda, hermes-kms).

Assisted-by: Hermes Agent (Nous Research), Qwen 3.8
Signed-off-by: AIBlizzard <325964303+AIBlizzard@users.noreply.github.com>
---
 nixos/modules/module-list.nix                 |    2 +-
 nixos/modules/services/networking/apollo.nix  |  140 -
 nixos/modules/services/networking/hermes.nix  |  164 +
 nixos/tests/all-tests.nix                     |    2 +-
 nixos/tests/apollo.nix                        |   49 -
 nixos/tests/hermes.nix                        |   49 +
 pkgs/by-name/ap/apollo/package-lock.json      | 3553 -----------------
 pkgs/by-name/ap/apollo/package.nix            |  240 --
 pkgs/by-name/ap/apollo/updater.sh             |   20 -
 pkgs/by-name/he/hermes/package-lock.json      | 3553 +++++++++++++++++
 pkgs/by-name/he/hermes/package.nix            |  240 ++
 pkgs/by-name/he/hermes/updater.sh             |   20 +
 pkgs/os-specific/linux/hermes-kms/default.nix |   64 +
 pkgs/top-level/all-packages.nix               |    6 +-
 pkgs/top-level/linux-kernels.nix              |    1 +
 15 files changed, 4097 insertions(+), 4006 deletions(-)
 delete mode 100644 nixos/modules/services/networking/apollo.nix
 create mode 100644 nixos/modules/services/networking/hermes.nix
 delete mode 100644 nixos/tests/apollo.nix
 create mode 100644 nixos/tests/hermes.nix
 delete mode 100644 pkgs/by-name/ap/apollo/package-lock.json
 delete mode 100644 pkgs/by-name/ap/apollo/package.nix
 delete mode 100755 pkgs/by-name/ap/apollo/updater.sh
 create mode 100644 pkgs/by-name/he/hermes/package-lock.json
 create mode 100644 pkgs/by-name/he/hermes/package.nix
 create mode 100755 pkgs/by-name/he/hermes/updater.sh
 create mode 100644 pkgs/os-specific/linux/hermes-kms/default.nix

[nixlore: this patch is 291003 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/networking/apollo.nix b/nixos/modules/services/networking/apollo.nix
diff --git a/nixos/modules/services/networking/hermes.nix b/nixos/modules/services/networking/hermes.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/apollo.nix b/nixos/tests/apollo.nix
diff --git a/nixos/tests/hermes.nix b/nixos/tests/hermes.nix
diff --git a/pkgs/by-name/ap/apollo/package-lock.json b/pkgs/by-name/ap/apollo/package-lock.json
diff --git a/pkgs/by-name/ap/apollo/package.nix b/pkgs/by-name/ap/apollo/package.nix
diff --git a/pkgs/by-name/ap/apollo/updater.sh b/pkgs/by-name/ap/apollo/updater.sh
diff --git a/pkgs/by-name/he/hermes/package-lock.json b/pkgs/by-name/he/hermes/package-lock.json
diff --git a/pkgs/by-name/he/hermes/package.nix b/pkgs/by-name/he/hermes/package.nix
diff --git a/pkgs/by-name/he/hermes/updater.sh b/pkgs/by-name/he/hermes/updater.sh
diff --git a/pkgs/os-specific/linux/hermes-kms/default.nix b/pkgs/os-specific/linux/hermes-kms/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3f3b7527a54f57eed126eb74aa78b43f3ae965c3.patch
