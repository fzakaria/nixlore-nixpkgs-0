From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-bridge: 3.25.0 -> 3.27.1
Date: Thu, 08 Oct 2026 15:41:02 +0000
Message-ID: <571770.patch.13579ba4b5ee@nixpkgs.nixlore.dev>
In-Reply-To: <571770@nixpkgs.nixlore.dev>
References: <571770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571770/commits/13579ba4b5ee67b987d93b3d9965f6516c5002e9
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ProtonMail/proton-bridge/blob/v3.27.1/Changelog.md

protonmail-bridge-gui inherits version and src, so it is bumped too.
Drop the qt6_generate_deploy_app_script patch (9b282369): upstream
switched FILENAME_VARIABLE to OUTPUT_SCRIPT in 3.26.0, so it no
longer applies.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/protonmail-bridge-gui/package.nix | 6 ------
 pkgs/by-name/pr/protonmail-bridge/package.nix     | 6 +++---
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
index 483c09a3210e..263573a4d9b4 100644
--- a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
+++ b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
@@ -26,12 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Use `gtest` from Nixpkgs to allow an offline build
     ./use-nix-googletest.patch
-    # fix: qt6_generate_deploy_app_script deprecated keyword
-    (fetchpatch2 {
-      url = "https://github.com/daniel-fahey/proton-bridge/commit/9b282369523ce2aabcf95369a2ed3867efb5a4ac.patch?full_index=1";
-      relative = guiSourcePath;
-      hash = "sha256-CGBelsplAqLI+6GtDR+VELfVsLoHPN0324gfZ3obKpI=";
-    })
     # fix: make libQt6WaylandEglClientHwIntegration conditional for Qt 6.10
     (fetchpatch2 {
       url = "https://github.com/daniel-fahey/proton-bridge/commit/7823fe4904186253798fc633724988d43dd642e0.patch?full_index=1";
diff --git a/pkgs/by-name/pr/protonmail-bridge/package.nix b/pkgs/by-name/pr/protonmail-bridge/package.nix
index 2b8fc22c03da..ec8b47b6e3e2 100644
--- a/pkgs/by-name/pr/protonmail-bridge/package.nix
+++ b/pkgs/by-name/pr/protonmail-bridge/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "protonmail-bridge";
-  version = "3.25.0";
+  version = "3.27.1";
 
   src = fetchFromGitHub {
     owner = "ProtonMail";
     repo = "proton-bridge";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kKwsfFns5eKOEyljUB5DRozb0N6sabY4RGYt9MeePOo=";
+    hash = "sha256-hQuIaL4t/FaihXvKHrRJhZ90va4uOgAC0h9beQQVN4A=";
   };
 
-  vendorHash = "sha256-Ox/Y6aVkL14YkN2kasT7DtBZkcUA1qcrsb0Yoa4Oizw=";
+  vendorHash = "sha256-mfDtRWyT5MAK7Z56RuA8BOyTdPv7h8ovkuATrtIl/Gs=";
 
   nativeBuildInputs = [ pkg-config ];
 
