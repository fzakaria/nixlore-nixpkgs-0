From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ladspa-sdk: 1.15 -> 1.17
Date: Mon, 17 Nov 2025 23:47:17 +0000
Message-ID: <462732.patch.9ad49c82b8f6@nixpkgs.nixlore.dev>
In-Reply-To: <462732@nixpkgs.nixlore.dev>
References: <462732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462732/commits/9ad49c82b8f6a7795aeb2f2978d6da595dc27c8f
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladspa-sdk/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladspa-sdk/package.nix b/pkgs/by-name/la/ladspa-sdk/package.nix
index 6f154ea224d8..561e7a3fec96 100644
--- a/pkgs/by-name/la/ladspa-sdk/package.nix
+++ b/pkgs/by-name/la/ladspa-sdk/package.nix
@@ -2,16 +2,19 @@
   lib,
   stdenv,
   fetchurl,
+  libsndfile,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladspa-sdk";
-  version = "1.15";
+  version = "1.17";
   src = fetchurl {
     url = "https://www.ladspa.org/download/ladspa_sdk_${finalAttrs.version}.tgz";
-    sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
+    hash = "sha256-J9JPJ55Lgb0X7L3MOOTEKZG7OIgmwLIABnzg61nT2ls=";
   };
 
+  buildInputs = [ libsndfile ];
+
   sourceRoot = "ladspa_sdk_${finalAttrs.version}/src";
 
   strictDeps = true;
@@ -41,10 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
       The LADSPA SDK, including the ladspa.h API header file,
       ten example LADSPA plugins and
       three example programs (applyplugin, analyseplugin and listplugins).
+      For just ladspa.h, use the ladspaH package.
     '';
     homepage = "http://www.ladspa.org/ladspa_sdk/overview.html";
     license = lib.licenses.lgpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
+    maintainers = with lib.maintainers; [ magnetophon ];
     platforms = lib.platforms.linux;
   };
 })
