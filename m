From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] tunefish: use writableTmpDirAsHomeHook
Date: Fri, 13 Feb 2026 11:02:27 +0000
Message-ID: <490081.patch.9b1e7a73be4e@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/9b1e7a73be4e9af216b905b9cf8fd54a155189d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tunefish/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
index 170dc7d91446..06a460507de2 100644
--- a/pkgs/by-name/tu/tunefish/package.nix
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -13,6 +13,7 @@
   libxext,
   libxinerama,
   libxrandr,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     python3
+    writableTmpDirAsHomeHook # silences build warnings
   ];
 
   buildInputs = [
@@ -52,9 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     "CONFIG=Release"
   ];
 
-  # silences build warnings
-  env.HOME = "/build";
-
   postPatch = ''
     patchShebangs src/tunefish4/generate-lv2-ttl.py
   '';
