From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] vmTools: drop Fedora 42
Date: Wed, 07 Oct 2026 23:44:10 +0000
Message-ID: <571542.patch.ddb5b5f82754@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542/commits/ddb5b5f8275439a6321abc15914875fe5890eabd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora 42 reached end of life after the release of Fedora 44.

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/build-helpers/special/vm-tools.section.md |  1 -
 doc/release-notes/rl-2611.section.md          |  2 ++
 pkgs/build-support/vm/default.nix             | 16 ----------------
 pkgs/build-support/vm/test.nix                |  3 +--
 4 files changed, 3 insertions(+), 19 deletions(-)

diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index a90e94c29daa..f3c576269288 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -109,7 +109,6 @@ A set of functions that build a predefined set of minimal Linux distributions im
 ### Images {#vm-tools-diskImageFuns-images}
 
 * Fedora
-  * `fedora42x86_64`
   * `fedora43x86_64`
   * `fedora44x86_64`
 * Rocky Linux
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ca55c9aecfd4..e019b9d59c28 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -151,6 +151,8 @@
   Additionally, the kernel module tree used inside the VM has been split out of the `kernel` argument into a new `kernelModules` argument (defaulting to `kernel`).
   Callers that overrode `kernel` with a module tree (e.g. from `pkgs.aggregateModules`) to make extra modules available must now pass it via `kernelModules` instead, keeping `kernel` pointing at a bootable kernel derivation.
 
+- `vmTools` no longer provides disk images for end-of-life distributions: `fedora42x86_64` has been removed.
+
 - The JetBrains IDEs have all been moved to the top-level:
   - `jetbrains.idea` and `jetbrains.idea-oss` have been renamed to `intellij-idea` and `intellij-idea-oss` respectively.
   - `jetbrains.mps` has been renamed to `jetbrains-mps`.
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 0cd1267945d6..574bd195e278 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1030,22 +1030,6 @@ let
   # The set of supported RPM-based distributions.
 
   rpmDistros = {
-    fedora42x86_64 = {
-      name = "fedora-42-x86_64";
-      fullName = "Fedora 42 (x86_64)";
-      packagesList = fetchurl {
-        url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/42/Everything/x86_64/os/repodata/cd483b35df017d68b73a878a392bbf666a43d75db54c386e4720bc369eb5c3a3-primary.xml.zst";
-        hash = "sha256-zUg7Nd8BfWi3OoeKOSu/ZmpD1121TDhuRyC8Np61w6M=";
-      };
-      urlPrefix = "https://dl.fedoraproject.org/pub/fedora/linux/releases/42/Everything/x86_64/os";
-      archs = [
-        "noarch"
-        "x86_64"
-      ];
-      packages = commonFedoraPackages;
-      unifiedSystemDir = true;
-    };
-
     fedora43x86_64 = {
       name = "fedora-43-x86_64";
       fullName = "Fedora 43 (x86_64)";
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 97152d402585..80ccbe8db58f 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -33,7 +33,7 @@ in
     stdenv.mkDerivation {
       inherit (hello) pname version src;
 
-      diskImage = diskImages.fedora42x86_64;
+      diskImage = diskImages.fedora44x86_64;
       diskImageFormat = "qcow2";
       memSize = 512;
     }
@@ -64,7 +64,6 @@ in
   );
 
   # RPM-based distros
-  testFedora42Image = makeImageTestScript diskImages.fedora42x86_64;
   testFedora43Image = makeImageTestScript diskImages.fedora43x86_64;
   testFedora44Image = makeImageTestScript diskImages.fedora44x86_64;
   testRocky9Image = makeImageTestScript diskImages.rocky9x86_64;
