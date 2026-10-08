From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] gi-docgen: remove redundant __structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 20:47:10 +0000
Message-ID: <571869.patch.522b3db697f3@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/522b3db697f3eb7835f56773b5f67dbf6b0c240c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gi-docgen/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
index 3fbb9b0aae50..c8d63189d284 100644
--- a/pkgs/by-name/gi/gi-docgen/package.nix
+++ b/pkgs/by-name/gi/gi-docgen/package.nix
@@ -8,14 +8,14 @@
   versionCheckHook,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gi-docgen";
   version = "2026.1";
 
   pyproject = false;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gi-docgen/${lib.versions.major version}/gi-docgen-${version}.tar.xz";
+    url = "mirror://gnome/sources/gi-docgen/${lib.versions.major finalAttrs.version}/gi-docgen-${finalAttrs.version}.tar.xz";
     hash = "sha256-wxbWwEaZl2toI5Eqrh+ypqP/olU7Qivoj7VuuIGs9Hk=";
   };
 
@@ -42,8 +42,6 @@ python3.pkgs.buildPythonApplication rec {
   nativeCheckInputs = [ versionCheckHook ];
   # doCheck = false; # no tests - restore this after versionCheckHook can be moved
 
-  __structuredAttrs = true;
-
   postFixup = ''
     # Do not propagate Python
     substituteInPlace $out/nix-support/propagated-build-inputs \
@@ -63,4 +61,4 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.asl20; # OR GPL-3.0-or-later
     teams = [ lib.teams.gnome ];
   };
-}
+})
