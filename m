From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libmaddy-markdown: use cmake build system
Date: Sun, 03 Aug 2025 19:46:22 +0000
Message-ID: <430728.patch.45c83a49be3b@nixpkgs.nixlore.dev>
In-Reply-To: <430728@nixpkgs.nixlore.dev>
References: <430728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430728/commits/45c83a49be3bb465ec17486ce2c8154480bdd78e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmaddy-markdown/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/libmaddy-markdown/package.nix b/pkgs/by-name/li/libmaddy-markdown/package.nix
index 5c659e7ddd15..621c7d857094 100644
--- a/pkgs/by-name/li/libmaddy-markdown/package.nix
+++ b/pkgs/by-name/li/libmaddy-markdown/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  stdenvNoCC,
+  stdenv,
   fetchFromGitHub,
+  cmake,
   nix-update-script,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libmaddy-markdown";
   version = "1.6.0";
 
@@ -16,17 +17,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-WMueY199ngw9BtHSY8zypfPZjWaQsSLUx8FDfQbBt5g=";
   };
 
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/include/maddy
-    install -Dm444 include/maddy/* -t $out/include/maddy
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [
+    cmake
+  ];
 
   passthru.updateScript = nix-update-script { };
 
