From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] subversion: use finalAttrs
Date: Mon, 13 Apr 2026 11:44:24 +0000
Message-ID: <509535.patch.a254e9fff345@nixpkgs.nixlore.dev>
In-Reply-To: <509535@nixpkgs.nixlore.dev>
References: <509535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509535/commits/a254e9fff345d05fff12166cd04d1e5085bbde04
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index da4e42a1b12f..ac5a3e8216ce 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -43,12 +43,12 @@ let
       sha256,
       extraPatches ? [ ],
     }:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation (finalAttrs: {
       inherit version;
       pname = "subversion${lib.optionalString (!bdbSupport && perlBindings && pythonBindings) "-client"}";
 
       src = fetchurl {
-        url = "mirror://apache/subversion/subversion-${version}.tar.bz2";
+        url = "mirror://apache/subversion/subversion-${finalAttrs.version}.tar.bz2";
         inherit sha256;
       };
 
@@ -189,7 +189,7 @@ let
         maintainers = [ ];
         platforms = lib.platforms.linux ++ lib.platforms.darwin;
       };
-    };
+    });
 
 in
 {
