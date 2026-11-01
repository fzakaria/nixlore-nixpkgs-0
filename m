From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antares: upgrade nodejs 22 -> 26
Date: Sun, 01 Nov 2026 20:38:51 +0000
Message-ID: <581924.patch.5494850c1e84@nixpkgs.nixlore.dev>
In-Reply-To: <581924@nixpkgs.nixlore.dev>
References: <581924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581924/commits/5494850c1e8465491205bcdf890d4f26ee37a64e
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antares/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index 7065275bf22c..76d0112d1043 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -3,7 +3,7 @@
   lib,
   buildNpmPackage,
   electron,
-  nodejs_22,
+  nodejs_26,
   makeDesktopItem,
   copyDesktopItems,
   icoutils,
@@ -21,22 +21,22 @@ buildNpmPackage rec {
     hash = "sha256-A/ievIKXfFGu90aijxhmEWvfg2RqDtd7AtU+iyma3lU=";
   };
 
-  npmDepsHash = "sha256-X2dG75fpeXeU40wb22KAI7tDBybFwWUpKVj0Mlo3xhc=";
+  npmDepsHash = "sha256-fx/qwz3znXkLi81VLW2tB7TAZGO4M1dkzjzKcj3M4NA=";
 
   patches = [
     # Since version 0.7.28, package-lock is not updated properly so this patch update it to be able to build the package
     # This patch will probably be removed in the next version
     # If it does not build without it, you just need to do a npm update in the antares project and copy the patch
-    # https://github.com/antares-sql/antares/pull/1005
+    # https://github.com/antares-sql/antares/pull/1050
     (fetchpatch2 {
-      url = "https://github.com/antares-sql/antares/commit/6b2a45d93cf7fefdc92e0d87f390cd21a069b9a4.patch?full_index=1";
-      hash = "sha256-2dOGY0K6jMxSLNLDhwy/+ysTRB24XRXSoDu1AVxi4w4=";
+      url = "https://github.com/antares-sql/antares/commit/8fda56b28892dbaab2cbab0fee2db096bc4930c4.patch?full_index=1";
+      hash = "sha256-uDOEcakBuhbznb7eonJW2NC8QQX4HYR+6+Xa3TO6kFU=";
     })
   ];
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_26;
 
-  buildInputs = [ nodejs_22 ];
+  buildInputs = [ nodejs_26 ];
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -44,6 +44,7 @@ buildNpmPackage rec {
   ];
 
   npmBuildScript = "compile";
+  npmRebuildFlags = [ "--ignore-scripts" ];
 
   installPhase = ''
     runHook preInstall
