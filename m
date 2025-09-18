From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: remove vips override
Date: Thu, 18 Sep 2025 12:03:04 +0000
Message-ID: <444009.patch.e6822a540ae9@nixpkgs.nixlore.dev>
In-Reply-To: <444009@nixpkgs.nixlore.dev>
References: <444009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444009/commits/e6822a540ae9138275dd60f94b11339b6325c7e5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zipline/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 371922fa4017..d7cdf9614252 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -28,22 +28,6 @@ let
     PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines "introspection-engine";
     PRISMA_FMT_BINARY = lib.getExe' prisma-engines "prisma-fmt";
   };
-
-  vips' = vips.overrideAttrs (
-    finalAttrs: prevAttrs: {
-      version = "8.17.1";
-      src = fetchFromGitHub {
-        inherit (prevAttrs.src) owner repo;
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-Sc2BWdQIgL/dI0zfbEQVCs3+1QBrLE7BsE3uFHe9C/c=";
-        postFetch = ''
-          rm -r $out/test/test-suite/images/
-        '';
-      };
-      outputs = lib.remove "devdoc" prevAttrs.outputs;
-      mesonFlags = lib.remove (lib.mesonBool "gtk_doc" true) prevAttrs.mesonFlags;
-    }
-  );
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    vips'
+    vips
   ];
 
   nativeBuildInputs = [
