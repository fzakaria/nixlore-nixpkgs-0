From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: enable __structuredAttrs and strictDeps
Date: Wed, 24 Jun 2026 11:23:18 +0000
Message-ID: <534904.patch.0645730af245@nixpkgs.nixlore.dev>
In-Reply-To: <534904@nixpkgs.nixlore.dev>
References: <534904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534904/commits/0645730af245152db047cb5bb8599daf797c62b6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbang/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index 501f3dbc8503..a2a6a029f981 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   jdk,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   curl,
 }:
@@ -12,6 +13,9 @@ stdenv.mkDerivation rec {
   version = "0.136.0";
   pname = "jbang";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://github.com/jbangdev/jbang/releases/download/v${version}/${pname}-${version}.tar";
     sha256 = "sha256-MsP4iLquOwJWlV7EPxSuAPWuyTv1PPSyQCrVdq4lPlM=";
@@ -19,6 +23,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   installPhase = ''
     runHook preInstall
     rm bin/jbang.{cmd,ps1}
