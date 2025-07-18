From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openjfx: also build jmods
Date: Fri, 18 Jul 2025 02:52:41 +0000
Message-ID: <426266.patch.660d856aea90@nixpkgs.nixlore.dev>
In-Reply-To: <426266@nixpkgs.nixlore.dev>
References: <426266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426266/commits/660d856aea90deb82b439999d92137c73bf030c4
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to use `jlink` to combine it with a JDK, for example, the
JavaFX-less `temurin-bin`.
---
 pkgs/by-name/op/openjfx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 0b15ba7706c6..05c6227d4558 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation {
     data = ./. + "/${featureVersion}/deps.json";
   };
 
-  gradleBuildTask = "sdk";
+  gradleBuildTask = "jmods";
 
   stripDebugList = [ "." ];
 
@@ -145,6 +145,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     cp -r build/modular-sdk $out
+    cp -r build/jmods $out/jmods
   '';
 
   postFixup = ''
