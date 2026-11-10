From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixVersions: rewrite README
Date: Tue, 10 Nov 2026 15:38:31 +0000
Message-ID: <586188.patch.1faad049ddab@nixpkgs.nixlore.dev>
In-Reply-To: <586188@nixpkgs.nixlore.dev>
References: <586188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586188/commits/1faad049ddab66ae5c424d7e76c9e9b6e481fa1a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable bumps go to master now that NixOS tests no longer depend on Nix
by default (#553728). Reorganize the README around the three kinds of
update, and list the NixOS tests that exercise the stable package and
its commonly used experimental features.
---
 pkgs/tools/package-management/nix/README.md | 82 ++++++++++++++++-----
 1 file changed, 62 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/package-management/nix/README.md b/pkgs/tools/package-management/nix/README.md
index 5682d4922810..f6ce05038244 100644
--- a/pkgs/tools/package-management/nix/README.md
+++ b/pkgs/tools/package-management/nix/README.md
@@ -1,41 +1,83 @@
-# Steps for Testing New Releases
+# Maintaining `nixVersions`
 
-## Patch Releases or Updating `nixVersions.{latest,git}`
+## Attributes
 
-Branch to merge into: **master** or **release-$nixos-version**
+- `nixVersions.nix_2_X` and `nixVersions.nixComponents_2_X`: one per maintained release series.
+- `nixVersions.latest`: the newest release series.
+- `nixVersions.stable`: the series that `pkgs.nix` and NixOS use by default.
+  It carries an extra test, `nix-fallback-paths`, which checks that [`nix-fallback-paths.nix`](../../../../nixos/modules/installer/tools/nix-fallback-paths.nix) matches its version.
+- `nixVersions.git`: a snapshot of the Nix `master` branch.
 
-Build the affected Nix packages and run their tests on the following platforms: **x86_64-linux**, **aarch64-linux**, and **aarch64-darwin**.
-If you lack the necessary hardware for these platforms, you may need to ask others for assistance with the builds.
-Alternatively, you can request access to the Nix community builder for all platforms [here](https://github.com/NixOS/aarch64-build-box) and [here](https://nix-community.org/community-builder/).
+Dropped series are replaced with a `throw` in the alias section at the bottom of [`default.nix`](./default.nix).
 
-To build all dependent packages, use:
+## Patch releases and `latest`/`git` updates
+
+Branch to merge into: **master**, then backport to **release-$nixos-version** if that release ships the series.
+
+The update script bumps every `nix_2_X` to its newest patch release, refreshes the fallback paths for `stable`, and updates `git`, making one commit for each:
 
 ```
-nixpkgs-review pr <your-pull-request>
+./pkgs/tools/package-management/nix/update-all.sh
+```
+
+If you update by hand and the series is `stable`, refresh the fallback paths as well:
+
+```
+# Replace $version with the full Nix version, e.g. 2.35.6
+curl https://releases.nixos.org/nix/nix-$version/fallback-paths.nix > nixos/modules/installer/tools/nix-fallback-paths.nix
 ```
 
-And to build all important NixOS tests, run:
+Then follow [Testing](#testing).
+
+## Bumping `nixVersions.stable` to a new release series
+
+Branch to merge into: **master** as NixOS tests [no longer](https://github.com/NixOS/nixpkgs/pull/553728) depend on Nix by default.
+If the bump lands close to a NixOS branch-off, coordinate with the release managers first.
+
+1. Point `stable` at the new series in [`default.nix`](./default.nix), and refresh the fallback paths as described above in the same commit.
+2. Check the consumers that pin a series (`rg 'nixVersions\.(nix|nixComponents)_2_'`).
+   They are pinned for API compatibility and do not have to move with `stable`, but the old series has to stay until they do.
+3. Consider a highlight in the NixOS release notes linking to the upstream release notes.
+4. Follow [Testing](#testing), including the extra NixOS tests for `stable`.
+
+## Testing
+
+Build and test on **x86_64-linux**, **aarch64-linux** and **aarch64-darwin**.
+If you lack the hardware, ask others for help, or request access to the Nix community builders [here](https://github.com/NixOS/aarch64-build-box) and [here](https://nix-community.org/community-builder/).
+
+Build the packages that depend on the changed attributes:
 
 ```
-# Replace $version with the actual Nix version
-nix-build nixVersions.nix_$version.tests
+nixpkgs-review pr <your-pull-request>
 ```
 
-Be sure to also update the `nix-fallback-paths` whenever you do a patch release for `nixVersions.stable`.
+Run the package's own tests:
 
 ```
-# Replace $version with the actual Nix version
-curl https://releases.nixos.org/nix/nix-$version/fallback-paths.nix > nixos/modules/installer/tools/nix-fallback-paths.nix
+# Replace $version with the release series, e.g. 2_35
+nix-build -A nixVersions.nix_$version.tests
 ```
 
-## Major Version Bumps
+On Linux, `misc`, `upgrade` and `simpleUefiSystemdBoot` in that set are NixOS tests that always use `nixVersions.stable`, whichever series you build them from.
 
-If you're updating `nixVersions.stable`, follow all the steps mentioned above, but use the **staging** branch for your pull request (or **staging-next** after coordinating with the people in Matrix `#staging:nixos.org`).
-This is necessary because, at the end of the staging-next cycle, the NixOS tests are built through the [staging-next-small](https://hydra.nixos.org/jobset/nixos/staging-next-small) jobset.
-Especially NixOS installer tests are important to look at here.
+### Extra NixOS tests for `stable`
 
-There is a script to update minor versions:
+When `stable` changes, also run the NixOS tests that use it.
+Besides the installer, these cover the experimental features that are widely used in practice (`flakes`, `nix-command`, `ca-derivations`, `auto-allocate-uids`, `local-overlay-store`) and remote stores:
 
 ```
-./pkgs/tools/package-management/nix/update-all.sh
+nix-build --keep-going \
+  -A nixosTests.installer.simple \
+  -A nixosTests.installer.simpleUefiGrub \
+  -A nixosTests.installer.switchToFlake \
+  -A nixos-rebuild-ng.tests.repl \
+  -A nixosTests.nixos-rebuild-target-host \
+  -A nixosTests.replace-dependencies \
+  -A nixosTests.nix-daemon-unprivileged \
+  -A nixosTests.nix-local-store \
+  -A nixosTests.nix-serve-ssh \
+  -A nixosTests.nar-serve \
+  -A nixosTests.binary-cache \
+  -A nixosTests.binary-cache-xz \
+  -A nixosTests.binary-cache-no-compression
 ```
