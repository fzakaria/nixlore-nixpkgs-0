From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] playonlinux: 4.4 -> 4.4-unstable-2025-11-07, fix build, modernize
Date: Sat, 27 Dec 2025 04:26:02 +0000
Message-ID: <474497.patch.a66e7925035e@nixpkgs.nixlore.dev>
In-Reply-To: <474497@nixpkgs.nixlore.dev>
References: <474497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474497/commits/a66e7925035ec5b4432f1c53e4ce004b270ba3a1
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playonlinux/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pl/playonlinux/package.nix b/pkgs/by-name/pl/playonlinux/package.nix
index 034bae3febd4..392ad5b1d38d 100644
--- a/pkgs/by-name/pl/playonlinux/package.nix
+++ b/pkgs/by-name/pl/playonlinux/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv_32bit,
   makeWrapper,
-  fetchurl,
+  fetchFromGitHub,
   cabextract,
   gettext,
   gnupg,
@@ -33,7 +33,6 @@
 }:
 
 let
-  version = "4.4";
   stdenv = stdenv_32bit;
 
   binpath = lib.makeBinPath [
@@ -81,13 +80,15 @@ let
   );
 
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "playonlinux";
-  inherit version;
+  version = "4.4-unstable-2025-11-07";
 
-  src = fetchurl {
-    url = "https://www.playonlinux.com/script_files/PlayOnLinux/${version}/PlayOnLinux_${version}.tar.gz";
-    sha256 = "0n40927c8cnjackfns68zwl7h4d7dvhf7cyqdkazzwwx4k2xxvma";
+  src = fetchFromGitHub {
+    owner = "PlayOnLinux";
+    repo = "POL-POM-4";
+    rev = "a91f598837b3d77ead6f418ec300fd4d284fdfa4";
+    hash = "sha256-rFZ1+30aOgNH4G+i08lfy7dCoYmN7VFlG48zxHpXOQQ=";
   };
 
   patches = [
@@ -174,4 +175,4 @@ stdenv.mkDerivation {
     ];
     mainProgram = "playonlinux";
   };
-}
+})
