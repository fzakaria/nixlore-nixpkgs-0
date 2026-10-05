From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libraw: specify and test meta.pkgConfigModules
Date: Mon, 05 Oct 2026 11:23:22 +0000
Message-ID: <570475.patch.1b8c0a27616e@nixpkgs.nixlore.dev>
In-Reply-To: <570475@nixpkgs.nixlore.dev>
References: <570475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570475/commits/1b8c0a27616e2b48ff26e796018da7120884d572
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraw/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 7923d64d7e00..8ea07fc83bef 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  testers,
   fetchFromGitHub,
   autoreconfHook,
   lcms2,
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     inherit imagemagick hdrmerge;
     inherit (python3.pkgs) rawkit;
   };
@@ -56,5 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl2Plus
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "libraw"
+      "libraw_r"
+    ];
   };
 })
