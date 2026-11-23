From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] adoptopenjdk-icedtea-web: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:21 +0000
Message-ID: <592270.patch.295bd0f99094@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/295bd0f990940d78cecbb3f6c9b1d72d6a837d87
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
index 1e7f319a201c..679dd5ae6cdc 100644
--- a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
+++ b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
@@ -45,9 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     npapi_sdk
   ];
 
-  preConfigure = ''
-    configureFlagsArray+=("BIN_BASH=${bash}/bin/bash")
-  '';
   strictDeps = true;
 
   patches = [ ./patches/0001-make-cargo-work-with-nix-build-on-linux.patch ];
@@ -74,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-itw-libs=DISTRIBUTION"
     "--with-jdk-home=${jdk.home}"
     "--disable-docs"
+    "BIN_BASH=${bash}/bin/bash"
   ];
 
   mozillaPlugin = "/lib";
@@ -86,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Java web browser plugin and an implementation of Java Web Start";
     longDescription = ''
