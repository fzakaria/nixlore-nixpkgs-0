From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skimpdf: add wrappers for cli tools
Date: Wed, 22 Jul 2026 04:56:08 +0000
Message-ID: <544437.patch.0672eaf66a3d@nixpkgs.nixlore.dev>
In-Reply-To: <544437@nixpkgs.nixlore.dev>
References: <544437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544437/commits/0672eaf66a3dcd84cd8e61021f3bbfd376348625
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skimpdf/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
index eb0e7c9c5606..d29d157a59c2 100644
--- a/pkgs/by-name/sk/skimpdf/package.nix
+++ b/pkgs/by-name/sk/skimpdf/package.nix
@@ -3,6 +3,7 @@
   lib,
   undmg,
   fetchurl,
+  makeWrapper,
 }:
 stdenv.mkDerivation rec {
   pname = "Skim";
@@ -14,14 +15,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-0IfdLeH6RPxf4OZWnNltN7tvvZWbWDQaMCmazd4UUi4=";
   };
 
-  nativeBuildInputs = [ undmg ];
+  nativeBuildInputs = [
+    undmg
+    makeWrapper
+  ];
 
   sourceRoot = ".";
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/Applications
+    mkdir -p $out/Applications $out/bin
     cp -R Skim.app $out/Applications
+    for app in displayline skimnotes skimpdf; do
+      makeWrapper $out/Applications/Skim.app/Contents/SharedSupport/$app $out/bin/$app
+    done
     runHook postInstall
   '';
 
