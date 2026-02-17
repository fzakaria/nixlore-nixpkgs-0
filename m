From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nf-test: 0.9.3 -> 0.9.4
Date: Tue, 17 Feb 2026 09:42:36 +0000
Message-ID: <491338.patch.8cd14fe3ad48@nixpkgs.nixlore.dev>
In-Reply-To: <491338@nixpkgs.nixlore.dev>
References: <491338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491338/commits/8cd14fe3ad48d74eeaafaa666e6c51c46bf50ab3
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nf-test/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nf/nf-test/package.nix b/pkgs/by-name/nf/nf-test/package.nix
index 82dc41015d81..308738c0a120 100644
--- a/pkgs/by-name/nf/nf-test/package.nix
+++ b/pkgs/by-name/nf/nf-test/package.nix
@@ -4,18 +4,18 @@
   makeWrapper,
   nextflow,
   nf-test,
-  openjdk11,
+  openjdk17,
   stdenv,
   testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "nf-test";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchurl {
     url = "https://github.com/askimed/nf-test/releases/download/v${finalAttrs.version}/nf-test-${finalAttrs.version}.tar.gz";
-    hash = "sha256-LLylgv34HiMXg+sjBbMdeLVPMV5+h+Z2xEWCiBqbNEY=";
+    hash = "sha256-A9k8HVIPqbfHZKqSY2wqOhgvZ9aSb3K4SdoLOypB2j8=";
   };
   sourceRoot = ".";
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 nf-test.jar $out/share/nf-test
 
     mkdir -p $out/bin
-    makeWrapper ${openjdk11}/bin/java $out/bin/nf-test \
+    makeWrapper ${openjdk17}/bin/java $out/bin/nf-test \
       --add-flags "-jar $out/share/nf-test/nf-test.jar" \
       --prefix PATH : ${lib.makeBinPath [ nextflow ]} \
 
