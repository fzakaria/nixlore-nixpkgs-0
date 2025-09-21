From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: upgrade to zulu25
Date: Sun, 21 Sep 2025 02:46:49 +0000
Message-ID: <444844.patch.b5441d0e6a6c@nixpkgs.nixlore.dev>
In-Reply-To: <444844@nixpkgs.nixlore.dev>
References: <444844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444844/commits/b5441d0e6a6cd8d5997df288fa9e84c672f369ae
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a test. Sparrow compiles and launches with zulu25, but
there are run-time errors and (I believe) loss of functionality.
---
 pkgs/by-name/sp/sparrow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index bcdd75194d5c..2ba0b101e64a 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -7,7 +7,7 @@
   makeDesktopItem,
   copyDesktopItems,
   autoPatchelfHook,
-  jdk23,
+  zulu25,
   gtk3,
   gsettings-desktop-schemas,
   writeScript,
@@ -27,7 +27,7 @@ let
   pname = "sparrow";
   version = "2.2.3";
 
-  openjdk = jdk23.override { enableJavaFX = true; };
+  openjdk = zulu25.override { enableJavaFX = true; };
 
   sparrowArch =
     {
@@ -139,7 +139,7 @@ let
       # Extract the JDK's JIMAGE and generate a list of modules.
       mkdir modules
       pushd modules
-      jimage extract ${openjdk}/lib/openjdk/lib/modules
+      jimage extract ${openjdk}/lib/modules
       ls | xargs -d " " -- echo > ../manifest.txt
       popd
     '';
