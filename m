From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atheme: 7.2.12 -> 7.2.12-unstable-2026-05-12
Date: Fri, 29 May 2026 22:07:39 +0000
Message-ID: <525737.patch.ecd7613dcdb7@nixpkgs.nixlore.dev>
In-Reply-To: <525737@nixpkgs.nixlore.dev>
References: <525737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525737/commits/ecd7613dcdb7ea21174d39f5e52c3d0ec55e8290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comes with pcre2 and y2k38 support.
---
 pkgs/by-name/at/atheme/package.nix | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/at/atheme/package.nix b/pkgs/by-name/at/atheme/package.nix
index 9008c59ff772..d465ca95425e 100644
--- a/pkgs/by-name/at/atheme/package.nix
+++ b/pkgs/by-name/at/atheme/package.nix
@@ -1,26 +1,31 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
   libmowgli,
   pkg-config,
   git,
   gettext,
-  pcre,
+  pcre2,
   libidn,
   libxcrypt,
   cracklib,
   openssl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atheme";
-  version = "7.2.12";
+  version = "7.2.12-unstable-2026-05-12";
 
-  src = fetchgit {
-    url = "https://github.com/atheme/atheme.git";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-KAC1ZPNo4TqfVryKOYYef8cRWRgFmyEdvl1bgvpGNiM=";
+  src = fetchFromGitHub {
+    owner = "atheme";
+    repo = "atheme";
+    rev = "23071cdf2c7b20210799218b485f97f06311b41f";
+    hash = "sha256-e7pD4ZXQ3irrpJJSDRuJu2pVMjxVe8AUzzVL5yCb9PA=";
+    # for modules and pinned libmowgli
+    fetchSubmodules = true;
+    # configure checks for git tree
     leaveDotGit = true;
   };
 
@@ -29,9 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     git
     gettext
   ];
+
   buildInputs = [
     libmowgli
-    pcre
+    pcre2
     libidn
     libxcrypt
     cracklib
@@ -47,6 +53,14 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-reproducible-builds"
   ];
 
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Set of services for IRC networks";
     homepage = "https://atheme.github.io/";
