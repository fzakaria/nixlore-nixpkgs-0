From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimacy: 1.2.0 -> 2.0.0
Date: Mon, 05 Jan 2026 11:17:45 +0000
Message-ID: <477114.patch.b4404384402e@nixpkgs.nixlore.dev>
In-Reply-To: <477114@nixpkgs.nixlore.dev>
References: <477114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477114/commits/b4404384402ef96d239f86ccfc02cfc02003ed50
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimacy/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/minimacy/package.nix b/pkgs/by-name/mi/minimacy/package.nix
index aa53e55a9635..5c618303ceab 100644
--- a/pkgs/by-name/mi/minimacy/package.nix
+++ b/pkgs/by-name/mi/minimacy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "minimacy";
-  version = "1.2.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ambermind";
     repo = "minimacy";
     rev = version;
-    hash = "sha256-uA+4dnhOnv7qRE7nqew8a14DGaQblsMY2uBZ+iyLtFU=";
+    hash = "sha256-VR7MCXRJHudFXBorjR6L/umn0p9NIu3zP2XMH3d9DHQ=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
@@ -55,9 +55,10 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     runHook preCheck
 
-    bin/${
-      if stdenv.hostPlatform.isDarwin then "minimacyMac" else "minimacy"
-    } system/demo/demo.fun.mandelbrot.mcy
+    prog=bin/${if stdenv.hostPlatform.isDarwin then "minimacyMac" else "minimacy"}
+
+    $prog programs/demo/demo.fun.mandelbrot.mcy
+    $prog programs/demo/demo.fun.maze.mcy
 
     runHook postCheck
   '';
@@ -66,7 +67,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/lib/minimacy
-    cp -r {README.md,LICENSE,system,rom,topLevel.mcy} $out/lib/minimacy
+    cp -r {README.md,LICENSE,rom,topLevel.mcy} $out/lib/minimacy
     install bin/minimacy* -Dt $out/bin
 
     runHook postInstall
