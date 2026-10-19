From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qidi-studio: 2.07.02.60 -> 2.07.02.73
Date: Mon, 19 Oct 2026 09:45:25 +0000
Message-ID: <575923.patch.85c1a23fe273@nixpkgs.nixlore.dev>
In-Reply-To: <575923@nixpkgs.nixlore.dev>
References: <575923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575923/commits/85c1a23fe273ebe27dcbda8a505cca2834826f64
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libsoup_3 to the FHS environment for the new runtime dependency.
---
 pkgs/by-name/qi/qidi-studio/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qi/qidi-studio/package.nix b/pkgs/by-name/qi/qidi-studio/package.nix
index 161fb9cbeeb7..3eb76a751ffb 100644
--- a/pkgs/by-name/qi/qidi-studio/package.nix
+++ b/pkgs/by-name/qi/qidi-studio/package.nix
@@ -1,17 +1,18 @@
 {
   appimageTools,
   fetchurl,
+  libsoup_3,
   webkitgtk_4_1,
   lib,
   makeWrapper,
 }:
 let
   pname = "qidi-studio";
-  version = "2.07.02.60";
+  version = "2.07.02.73";
 
   src = fetchurl {
     url = "https://github.com/QIDITECH/QIDIStudio/releases/download/v${version}/QIDIStudio_v0${version}_Ubuntu24.AppImage";
-    hash = "sha256-1H0rLI3V8W1I+KIbolQg/Wat9WsACMy1RIdyU0s8seg=";
+    hash = "sha256-sPOdXxGjzK4NNTwZzhfkgix+GL60wEMqaZRzfBiidvg=";
   };
 
   appimageContents = appimageTools.extract {
@@ -21,6 +22,7 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
   extraPkgs = pkgs: [
+    libsoup_3
     webkitgtk_4_1
   ];
 
