From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki: 1.45.1 -> 1.45.3
Date: Mon, 13 Apr 2026 14:48:18 +0000
Message-ID: <509590.patch.24b5fad68596@nixpkgs.nixlore.dev>
In-Reply-To: <509590@nixpkgs.nixlore.dev>
References: <509590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509590/commits/24b5fad68596f467c1f03066cba1be7ac4966746
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gerrit.wikimedia.org/r/plugins/gitiles/mediawiki/core/+/REL1_45/RELEASE-NOTES-1.45
---
 pkgs/by-name/me/mediawiki/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
index f5c3544abd52..137a750715aa 100644
--- a/pkgs/by-name/me/mediawiki/package.nix
+++ b/pkgs/by-name/me/mediawiki/package.nix
@@ -1,33 +1,19 @@
 {
   lib,
   stdenvNoCC,
-  fetchpatch,
   fetchurl,
   nixosTests,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "mediawiki";
-  version = "1.45.1";
+  version = "1.45.3";
 
   src = fetchurl {
     url = "https://releases.wikimedia.org/mediawiki/${lib.versions.majorMinor version}/mediawiki-${version}.tar.gz";
-    hash = "sha256-4vEmsZrsQiBRoKUODGq36QTzOzmIpHudqK+/0MCiUsw=";
+    hash = "sha256-XqjB8yHJ+Nuk0aweTsoYJ/sTUZ1KIZDiOfUUMgWKQmk=";
   };
 
-  patches = [
-    # Fix installation with postgres
-    (fetchpatch {
-      url = "https://gerrit.wikimedia.org/r/changes/mediawiki%2Fcore~1231289/revisions/4/patch?download";
-      decode = "base64 -d";
-      postFetch = ''
-        substituteInPlace $out \
-          --replace "/Installer/" "/installer/"
-      '';
-      hash = "sha256-bhfw5CW4EEpr2GTGda3va+EmM/vK6AqBfyoCcsSiqNQ=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace includes/installer/CliInstaller.php \
       --replace-fail '$vars = Installer::getExistingLocalSettings();' '$vars = null;'
