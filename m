From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wiseunpacker: rename pname, modernize
Date: Thu, 26 Nov 2026 21:45:51 +0000
Message-ID: <593867.patch.0fd4eb1287c7@nixpkgs.nixlore.dev>
In-Reply-To: <593867@nixpkgs.nixlore.dev>
References: <593867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593867/commits/0fd4eb1287c707b71b39bb4aa276e4c8950f5337
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiseunpacker/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wiseunpacker/package.nix b/pkgs/by-name/wi/wiseunpacker/package.nix
index 02c3ad4ac9e4..983d102ac6f1 100644
--- a/pkgs/by-name/wi/wiseunpacker/package.nix
+++ b/pkgs/by-name/wi/wiseunpacker/package.nix
@@ -1,18 +1,22 @@
 {
+  lib,
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  lib,
+  nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
-  pname = "WiseUnpacker";
+  pname = "wiseunpacker";
   version = "3.1.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "mnadareski";
     repo = "WiseUnpacker";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-7TKXGI3XO4oLIZCD21xOpxD5bZKiI6Qk+pyLdzo+kQ8=";
   };
 
@@ -27,10 +31,20 @@ buildDotnetModule (finalAttrs: {
 
   executables = [ "WiseUnpacker" ];
 
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/mnadareski/WiseUnpacker/";
-    description = "C# Wise installer unpacker based on HWUN and E_WISE ";
+    changelog = "https://github.com/mnadareski/WiseUnpacker/releases/tag/${finalAttrs.src.tag}";
+    description = "Wise installer unpacker based on REWise";
     maintainers = [ lib.maintainers.gigahawk ];
+    mainProgram = "WiseUnpacker";
     license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # libGrindCore from NuGet
+    ];
   };
 })
