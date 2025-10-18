From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: modernize
Date: Sat, 18 Oct 2025 05:12:17 +0000
Message-ID: <453117.patch.3f3d21062868@nixpkgs.nixlore.dev>
In-Reply-To: <453117@nixpkgs.nixlore.dev>
References: <453117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453117/commits/3f3d21062868a485474a5fb584d6325da9d23c0b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sw/swiftformat/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index a34e16966a33..d8cd71c45dde 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -3,31 +3,39 @@
   lib,
   fetchFromGitHub,
   swift,
-  swiftformat,
   swiftpm,
-  testers,
   versionCheckHook,
   nix-update-script,
 }:
 
-swift.stdenv.mkDerivation rec {
+swift.stdenv.mkDerivation (finalAttrs: {
   pname = "swiftformat";
   version = "0.58.5";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
-    rev = version;
-    sha256 = "sha256-QTfdMJpdm4m2YSZefPclGcAZFjyFgJeeWIYLf3apuFo=";
+    tag = finalAttrs.version;
+    hash = "sha256-QTfdMJpdm4m2YSZefPclGcAZFjyFgJeeWIYLf3apuFo=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     swift
     swiftpm
   ];
 
+  buildInputs = [
+    swiftpm
+  ];
+
   installPhase = ''
+    runHook preInstall
+
     install -D "$(swiftpmBinPath)/swiftformat" $out/bin/swiftformat
+
+    runHook postInstall
   '';
 
   nativeInstallCheckInputs = [
@@ -49,4 +57,4 @@ swift.stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
