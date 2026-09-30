From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openjdk: Auto-construct openjfx and jdk-bootstrap
Date: Wed, 30 Sep 2026 17:19:06 +0000
Message-ID: <568738.patch.28e1ddd5423c@nixpkgs.nixlore.dev>
In-Reply-To: <568738@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738/commits/28e1ddd5423c76fdf71ba01ca358ff7533ef7abc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses major version instead, and just pulls in javaPackages instead of
each individual package. A lot simpler and doesn't require adding
additional LoC with every new version.
---
 .../development/compilers/openjdk/generic.nix | 27 ++++---------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 44dc405aa450..81792f0da541 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -54,37 +54,20 @@
   # TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
   # which should be fixable, this is a no-rebuild workaround for GHC.
   headless ? lib.versionAtLeast featureVersion "21" && stdenv.targetPlatform.isGhcjs,
+  javaPackages,
 
   enableJavaFX ? false,
-  openjfx17,
-  openjfx21,
-  openjfx25,
   openjfx_jdk ?
-    {
-      "17" = openjfx17;
-      "21" = openjfx21;
-      "25" = openjfx25;
-    }
-    .${featureVersion} or (throw "JavaFX is not supported on OpenJDK ${featureVersion}"),
+    javaPackages."openjfx${featureVersion}"
+      or (throw "JavaFX is not supported on OpenJDK ${featureVersion}"),
 
   enableGtk ? true,
   gtk3,
   glib,
 
-  temurin-bin-8,
-  temurin-bin-11,
-  temurin-bin-17,
-  temurin-bin-21,
-  temurin-bin-25,
   jdk-bootstrap ?
-    {
-      "8" = temurin-bin-8.__spliced.buildBuild or temurin-bin-8;
-      "11" = temurin-bin-11.__spliced.buildBuild or temurin-bin-11;
-      "17" = temurin-bin-17.__spliced.buildBuild or temurin-bin-17;
-      "21" = temurin-bin-21.__spliced.buildBuild or temurin-bin-21;
-      "25" = temurin-bin-25.__spliced.buildBuild or temurin-bin-25;
-    }
-    .${featureVersion},
+    javaPackages.compiler.temurin-bin."jdk-${featureVersion}".__spliced.buildBuild
+      or javaPackages.compiler.temurin-bin."jdk-${featureVersion}",
 }:
 
 assert lib.assertMsg (enableGtk -> lib.versionAtLeast featureVersion "11")
