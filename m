From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libetonyek: 0.1.12 -> 0.1.13
Date: Sat, 21 Mar 2026 22:13:58 +0000
Message-ID: <502046.patch.9e8664d09a10@nixpkgs.nixlore.dev>
In-Reply-To: <502046@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046/commits/9e8664d09a10b99bdbe2086a2b2c4b4ec55f04f1
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add override for mdds 2.1
---
 pkgs/by-name/li/libetonyek/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libetonyek/package.nix b/pkgs/by-name/li/libetonyek/package.nix
index d128897c2140..cd105d0fac01 100644
--- a/pkgs/by-name/li/libetonyek/package.nix
+++ b/pkgs/by-name/li/libetonyek/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchFromGitLab,
   autoreconfHook,
   pkg-config,
   boost,
@@ -14,16 +15,26 @@
   mdds,
   zlib,
 }:
-
+let
+  mdds_2_1 = mdds.overrideAttrs {
+    version = "2.1.1";
+    src = fetchFromGitLab {
+      owner = "mdds";
+      repo = "mdds";
+      rev = "2.1.1";
+      hash = "sha256-a412LpgDiYM8TMToaUrTlHtblYS1HehzrDOwvIAAxiA=";
+    };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libetonyek";
-  version = "0.1.12";
+  version = "0.1.13";
 
   src = fetchFromGitHub {
     owner = "LibreOffice";
     repo = "libetonyek";
     rev = "libetonyek-${finalAttrs.version}";
-    hash = "sha256-dvYbV+7IakgOkGsZ+zaW+qgn/QoD6Jwq/juaE+7iYug=";
+    hash = "sha256-Dr4QhzZQzLNHf7OMMjUaR6WbnIQbu18LIiAjPD0sCsY=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     liblangtag
     librevenge
     libxml2
-    mdds
+    mdds_2_1
     zlib
   ];
 
