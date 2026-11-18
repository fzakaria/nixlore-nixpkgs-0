From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termsvg: 0.11.0 -> 0.13.0
Date: Wed, 18 Nov 2026 19:27:59 +0000
Message-ID: <590033.patch.a3c8950f747d@nixpkgs.nixlore.dev>
In-Reply-To: <590033@nixpkgs.nixlore.dev>
References: <590033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590033/commits/a3c8950f747d398002899554ef8122267170abaa
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MrMarble/termsvg/compare/v0.11.0...v0.13.0
---
 pkgs/by-name/te/termsvg/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/termsvg/package.nix b/pkgs/by-name/te/termsvg/package.nix
index e74789380e27..a70dc83f930d 100644
--- a/pkgs/by-name/te/termsvg/package.nix
+++ b/pkgs/by-name/te/termsvg/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "termsvg";
-  version = "0.11.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "MrMarble";
     repo = "termsvg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wV5b0HXf+DVSn5FbPU9/AXTaNKyenbxEGB9yI29e/cc=";
+    hash = "sha256-9IWSjOQBYKRaHL9YptjponIBegA84BrUgne/iH8Yl30=";
   };
 
-  vendorHash = "sha256-6cXckWJFc/nYlz0HeLHXaXWNFR7HLEfU10gd2K2zgq0=";
+  vendorHash = "sha256-CYyxhof8Rxmpp2mL+853iKm7z05dXu8mcjygnQqHQz8=";
 
   ldflags = [
     "-s"
@@ -25,6 +25,20 @@ buildGoModule (finalAttrs: {
     "-X=main.date=1970-01-01T00:00:00Z"
   ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # fatal: not a git repository: .git
+        "TestSVGLayoutMatrixCapturesNineVariantsAtTwoFrameRates"
+
+        # writes and execute shell scripts that lack patchShebang
+        "TestUpdateFilesizeUsesConventionalReduction"
+        "TestUpdateFilesizeCountsOnlyTheCheckedOutHistory"
+        "TestUpdateFilesizeRefusesAShallowClone"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   meta = {
     description = "Record, share and export your terminal as a animated SVG image";
     homepage = "https://github.com/MrMarble/termsvg";
