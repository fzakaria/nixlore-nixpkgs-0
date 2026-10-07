From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] vmTools: drop Debian 11
Date: Wed, 07 Oct 2026 23:44:12 +0000
Message-ID: <571542.patch.73edf962291a@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542/commits/73edf962291af79125aba07e27f36cebd1fd1df8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian 11 "Bullseye" LTS ended on 2026-08-31.

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/build-helpers/special/vm-tools.section.md |  2 --
 doc/release-notes/rl-2611.section.md          |  2 +-
 pkgs/build-support/vm/default.nix             | 22 -------------------
 pkgs/build-support/vm/test.nix                |  2 --
 4 files changed, 1 insertion(+), 27 deletions(-)

diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index f3c576269288..084723db3784 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -127,8 +127,6 @@ A set of functions that build a predefined set of minimal Linux distributions im
   * `ubuntu2204x86_64`
   * `ubuntu2404x86_64`
 * Debian
-  * `debian11i386`
-  * `debian11x86_64`
   * `debian12i386`
   * `debian12x86_64`
   * `debian13i386`
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index e019b9d59c28..8548bf9b87ea 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -151,7 +151,7 @@
   Additionally, the kernel module tree used inside the VM has been split out of the `kernel` argument into a new `kernelModules` argument (defaulting to `kernel`).
   Callers that overrode `kernel` with a module tree (e.g. from `pkgs.aggregateModules`) to make extra modules available must now pass it via `kernelModules` instead, keeping `kernel` pointing at a bootable kernel derivation.
 
-- `vmTools` no longer provides disk images for end-of-life distributions: `fedora42x86_64` has been removed.
+- `vmTools` no longer provides disk images for end-of-life distributions: `fedora42x86_64`, `debian11i386` and `debian11x86_64` have been removed.
 
 - The JetBrains IDEs have all been moved to the top-level:
   - `jetbrains.idea` and `jetbrains.idea-oss` have been renamed to `intellij-idea` and `intellij-idea-oss` respectively.
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 574bd195e278..c72b75a14816 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1415,28 +1415,6 @@ let
       ];
     };
 
-    debian11i386 = {
-      name = "debian-11.11-bullseye-i386";
-      fullName = "Debian 11.11 Bullseye (i386)";
-      packagesList = fetchurl {
-        url = "https://snapshot.debian.org/archive/debian/20260105T082626Z/dists/bullseye/main/binary-i386/Packages.xz";
-        hash = "sha256-kUg1VBUO6co/5bKloxncta49191oCeF05Hm399+UuDA=";
-      };
-      urlPrefix = "https://snapshot.debian.org/archive/debian/20260105T082626Z";
-      packages = commonDebianPackages;
-    };
-
-    debian11x86_64 = {
-      name = "debian-11.11-bullseye-amd64";
-      fullName = "Debian 11.11 Bullseye (amd64)";
-      packagesList = fetchurl {
-        url = "https://snapshot.debian.org/archive/debian/20260105T082626Z/dists/bullseye/main/binary-amd64/Packages.xz";
-        hash = "sha256-HDQFREKX6thkcRwY5kvOSBDbY7SDQKL52BGC2fI1rXE=";
-      };
-      urlPrefix = "https://snapshot.debian.org/archive/debian/20260105T082626Z";
-      packages = commonDebianPackages;
-    };
-
     debian12i386 = {
       name = "debian-12.12-bookworm-i386";
       fullName = "Debian 12.12 Bookworm (i386)";
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 80ccbe8db58f..4e0d696fc1bf 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -75,8 +75,6 @@ in
   testAmazon2023Image = makeImageTestScript diskImages.amazon2023x86_64;
 
   # Debian-based distros
-  testDebian11i386Image = makeImageTestScript diskImages.debian11i386;
-  testDebian11x86_64Image = makeImageTestScript diskImages.debian11x86_64;
   testDebian12i386Image = makeImageTestScript diskImages.debian12i386;
   testDebian12x86_64Image = makeImageTestScript diskImages.debian12x86_64;
   testDebian13i386Image = makeImageTestScript diskImages.debian13i386;
