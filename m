From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] daqp: add testers.hasCmakeConfigModules
Date: Sun, 06 Dec 2026 11:45:14 +0000
Message-ID: <598290.patch.28b23381c5f4@nixpkgs.nixlore.dev>
In-Reply-To: <598290@nixpkgs.nixlore.dev>
References: <598290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598290/commits/28b23381c5f499dfb9ad24cf3e89a8395d472ea5
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daqp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daqp/package.nix b/pkgs/by-name/da/daqp/package.nix
index f18fa77094a7..422fbd7ea68f 100644
--- a/pkgs/by-name/da/daqp/package.nix
+++ b/pkgs/by-name/da/daqp/package.nix
@@ -5,6 +5,7 @@
   cmake,
   eigen,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
 
   meta = {
     changelog = "https://github.com/darnstrom/daqp/releases/tag/${finalAttrs.src.tag}";
@@ -46,5 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
       renesat
     ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    cmakeConfigModules = [ "daqp" ];
   };
 })
