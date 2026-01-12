From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pbzx: modernize and adopt
Date: Mon, 12 Jan 2026 06:19:56 +0000
Message-ID: <479250.patch.335bba783256@nixpkgs.nixlore.dev>
In-Reply-To: <479250@nixpkgs.nixlore.dev>
References: <479250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479250/commits/335bba783256927c48d63c0743e0f9675d75f1c7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pbzx/package.nix | 42 ++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pb/pbzx/package.nix b/pkgs/by-name/pb/pbzx/package.nix
index 5076244d2e4e..cb980c5bfae0 100644
--- a/pkgs/by-name/pb/pbzx/package.nix
+++ b/pkgs/by-name/pb/pbzx/package.nix
@@ -1,37 +1,53 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
-  xz,
+  stdenv,
   xar,
+  xz,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pbzx";
   version = "1.0.2";
+
   src = fetchFromGitHub {
     owner = "NiklasRosenstein";
     repo = "pbzx";
-    rev = "v${version}";
-    sha256 = "0bwd7wmnhpz1n5p39mh6asfyccj4cm06hwigslcwbb3pdwmvxc90";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ILG+K293rMUZ1S9yaEBlRDLmnVYG1jRuseFfaCs/jS8=";
   };
+
   patches = [ ./stdin.patch ];
+
   buildInputs = [
-    xz
     xar
+    xz
   ];
+
   buildPhase = ''
-    ${stdenv.cc.targetPrefix}cc pbzx.c -llzma -lxar -o pbzx
+    runHook preBuild
+
+    $CC pbzx.c -llzma -lxar -o pbzx
+
+    runHook postBuild
   '';
+
   installPhase = ''
-    mkdir -p $out/bin
-    cp pbzx $out/bin
+    runHook preInstall
+
+    install -Dm755 -t $out/bin pbzx
+
+    runHook postInstall
   '';
+
   meta = {
     description = "Stream parser of Apple's pbzx compression format";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
+    homepage = "https://github.com/NiklasRosenstein/pbzx";
+    downloadPage = "https://github.com/NiklasRosenstein/pbzx/releases";
+    changelog = "https://github.com/NiklasRosenstein/pbzx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ prince213 ];
     mainProgram = "pbzx";
+    platforms = lib.platforms.unix;
   };
-}
+})
