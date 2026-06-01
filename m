From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-vaapi-driver: 2.4.1-unstable-2024-10-29 -> 2.4.5
Date: Mon, 01 Jun 2026 17:55:08 +0000
Message-ID: <526802.patch.0bea21a448d9@nixpkgs.nixlore.dev>
In-Reply-To: <526802@nixpkgs.nixlore.dev>
References: <526802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526802/commits/0bea21a448d960a07b86da4a41714f2fbb931b43
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irql-notlessorequal/intel-vaapi-driver/compare/fd727a4e9cb8b2878a1e93d4dddc8dd1c1a4e0ea...2.4.5

Changelog: https://github.com/irql-notlessorequal/intel-vaapi-driver/blob/2.4.5/NEWS
---
 pkgs/by-name/in/intel-vaapi-driver/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
index 33f06004ae1b..ab09fdabff43 100644
--- a/pkgs/by-name/in/intel-vaapi-driver/package.nix
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -20,15 +20,15 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "intel-vaapi-driver";
-  version = "2.4.1-unstable-2024-10-29";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
-    owner = "intel";
+    owner = "irql-notlessorequal";
     repo = "intel-vaapi-driver";
-    rev = "fd727a4e9cb8b2878a1e93d4dddc8dd1c1a4e0ea";
-    hash = "sha256-OMFdRjzpUKdxB9eK/1OLYLaOC3NHnzZVxmh6yKrbYoE=";
+    tag = finalAttrs.version;
+    hash = "sha256-exQBA42jCmwybE7WIfF83cjmzBdtluDzUtOdqt49HSg=";
   };
 
   # Set the correct install path:
@@ -67,10 +67,11 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://01.org/linuxmedia";
+    homepage = "https://github.com/irql-notlessorequal/intel-vaapi-driver";
+    changelog = "https://github.com/irql-notlessorequal/intel-vaapi-driver/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.mit;
     description = "VA-API user mode driver for Intel GEN Graphics family";
     longDescription = ''
@@ -89,4 +90,4 @@ stdenv.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
-}
+})
