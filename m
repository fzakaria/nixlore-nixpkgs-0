From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librdf_raptor2: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 19:05:44 +0000
Message-ID: <595732.patch.1c7a82bd467d@nixpkgs.nixlore.dev>
In-Reply-To: <595732@nixpkgs.nixlore.dev>
References: <595732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595732/commits/1c7a82bd467dd7846139935e3727dc5f12fafcc3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/librdf_raptor2/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librdf_raptor2/package.nix b/pkgs/by-name/li/librdf_raptor2/package.nix
index 033ea6cbba90..3d1bd82b6fdd 100644
--- a/pkgs/by-name/li/librdf_raptor2/package.nix
+++ b/pkgs/by-name/li/librdf_raptor2/package.nix
@@ -12,17 +12,18 @@
   flex,
   fetchpatch,
   static ? stdenv.hostPlatform.isStatic,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "raptor2";
   version = "2.0.16";
-  underscoredVersion = lib.strings.replaceStrings [ "." ] [ "_" ] version;
+  underscoredVersion = lib.strings.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
 
   src = fetchFromGitHub {
     owner = "dajobe";
     repo = "raptor";
-    rev = "${pname}_${underscoredVersion}";
+    tag = "raptor2_${finalAttrs.underscoredVersion}";
     hash = "sha256-Eic63pV2p154YkSmkqWr86fGTr+XmVGy5l5/6q14LQM=";
   };
 
@@ -64,6 +65,11 @@ stdenv.mkDerivation rec {
         'CMAKE_MINIMUM_REQUIRED(VERSION 3.10)'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "RDF Parser Toolkit";
     mainProgram = "rapper";
@@ -74,5 +80,6 @@ stdenv.mkDerivation rec {
     ];
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "raptor2" ];
   };
-}
+})
