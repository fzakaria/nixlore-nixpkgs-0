From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bbox: address initial reviews
Date: Fri, 02 Oct 2026 22:00:06 +0000
Message-ID: <569598.patch.853f830843fa@nixpkgs.nixlore.dev>
In-Reply-To: <569598@nixpkgs.nixlore.dev>
References: <569598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569598/commits/853f830843fa4a07beea2fc880114c9573b17637
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbox/package.nix | 23 +----------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
index 4e40f1b67d45..b7979c13c214 100644
--- a/pkgs/by-name/bb/bbox/package.nix
+++ b/pkgs/by-name/bb/bbox/package.nix
@@ -9,25 +9,10 @@
   sqlite,
   zstd,
 }:
-
-let
-  # separate components of bbox
-  # https://www.bbox.earth/#components
-  components = [
-    "asset"
-    "feature"
-    "map"
-    "processes"
-    "routing"
-    "tile"
-  ];
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bbox";
   version = "0.6.2";
 
-  outputs = [ "out" ] ++ components;
-
   src = fetchFromGitHub {
     owner = "bbox-services";
     repo = "bbox";
@@ -58,16 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     # server including all features
     "--package bbox-server"
-  ]
-  ++ builtins.map (c: "--package bbox-${c}-server") components;
+  ];
 
   cargoTestFlags = [ "--workspace" ];
 
-  postInstall = lib.concatMapStringsSep "\n" (c: ''
-    mkdir -p "${placeholder c}/bin"
-    mv "$out/bin/bbox-${c}-server" "${placeholder c}/bin/"
-  '') components;
-
   meta = {
     description = "Composable spatial services";
     homepage = "https://www.bbox.earth/";
