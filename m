From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dfc: switch upstream to github
Date: Wed, 08 Oct 2025 10:12:38 +0000
Message-ID: <449849.patch.e736fba66f9d@nixpkgs.nixlore.dev>
In-Reply-To: <449849@nixpkgs.nixlore.dev>
References: <449849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449849/commits/e736fba66f9dbc02a0302e330c6d9e2e6423c36b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://github.com/rolinh/dfc/issues/34#issuecomment-1432005989
---
 pkgs/by-name/df/dfc/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/df/dfc/package.nix b/pkgs/by-name/df/dfc/package.nix
index e7f82e23e77f..481c59d61da9 100644
--- a/pkgs/by-name/df/dfc/package.nix
+++ b/pkgs/by-name/df/dfc/package.nix
@@ -1,18 +1,20 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
   gettext,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dfc";
   version = "3.1.1";
 
-  src = fetchurl {
-    url = "https://projects.gw-computing.net/attachments/download/615/${pname}-${version}.tar.gz";
-    sha256 = "0m1fd7l85ckb7bq4c5c3g257bkjglm8gq7x42pkmpp87fkknc94n";
+  src = fetchFromGitHub {
+    owner = "rolinh";
+    repo = "dfc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k15q04dNWmHVeUabaCogkESQ+k63ZV7Xph2SMNpV/N8=";
   };
 
   # Fix for CMake v4
@@ -29,11 +31,12 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    homepage = "https://projects.gw-computing.net/projects/dfc";
+    homepage = "https://github.com/rolinh/dfc";
+    changelog = "https://github.com/rolinh/dfc/releases/tag/${finalAttrs.src.tag}";
     description = "Displays file system space usage using graphs and colors";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ qknight ];
     platforms = lib.platforms.all;
     mainProgram = "dfc";
   };
-}
+})
