From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aitrack: 0.6.5 -> 0-unstable-2024-10-17
Date: Fri, 28 Nov 2025 15:27:36 +0000
Message-ID: <465964.patch.469e035b2039@nixpkgs.nixlore.dev>
In-Reply-To: <465964@nixpkgs.nixlore.dev>
References: <465964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465964/commits/469e035b2039cd45642970fe2fe173eed3a36432
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change source to https://github.com/franzitrone/aitrack
---
 pkgs/by-name/ai/aitrack/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ai/aitrack/package.nix b/pkgs/by-name/ai/aitrack/package.nix
index 75543c9ffa9f..6d0e5ef1982a 100644
--- a/pkgs/by-name/ai/aitrack/package.nix
+++ b/pkgs/by-name/ai/aitrack/package.nix
@@ -7,21 +7,23 @@
   spdlog,
   onnxruntime,
   libsForQt5,
+  cmake,
 }:
 stdenv.mkDerivation {
   pname = "aitrack";
-  version = "0.6.5";
+  version = "0-unstable-2024-10-17";
 
   src = fetchFromGitHub {
-    owner = "mdk97";
-    repo = "aitrack-linux";
-    rev = "00bcca9b685abf3a19e4eab653198ca2b1895ae4";
-    sha256 = "sha256-pPvYVLUPYdjtJKdxqZI+JN7OZ4xw9gZ3baYTnJUSTGE=";
+    owner = "franzitrone";
+    repo = "aitrack";
+    rev = "fda5d6220046fcb74b41ff7a9e826002aae09b06";
+    sha256 = "sha256-LSVQwFX+rtnPz6kYFlrm9iphBOOGHaQsxjNSfUuFz3Q=";
   };
 
   nativeBuildInputs = [
     pkg-config
-    libsForQt5.qmake
+    cmake
+    libsForQt5.qt5.qttools
     libsForQt5.wrapQtAppsHook
   ];
 
@@ -37,9 +39,17 @@ stdenv.mkDerivation {
       --replace "/usr/share/" "$out/share/"
   '';
 
-  postInstall = ''
+  postBuild = ''
+    cp -r ../models models
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
     install -Dt $out/bin aitrack
     install -Dt $out/share/aitrack/models models/*
+
+    runHook postInstall
   '';
 
   meta = with lib; {
