From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] json-glib: enable structuredAttrs, use finalAttrs
Date: Fri, 20 Nov 2026 12:07:44 +0000
Message-ID: <590834.patch.9d685e465ab7@nixpkgs.nixlore.dev>
In-Reply-To: <590834@nixpkgs.nixlore.dev>
References: <590834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590834/commits/9d685e465ab7f5f9220fd36c11548e5a5743e79d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-glib/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
index 1439ceb1e8fc..4dd8c0fea97d 100644
--- a/pkgs/by-name/js/json-glib/package.nix
+++ b/pkgs/by-name/js/json-glib/package.nix
@@ -21,7 +21,7 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "json-glib";
   version = "1.10.8";
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional withIntrospection "devdoc";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/json-glib/${lib.versions.majorMinor version}/json-glib-${version}.tar.xz";
+    url = "mirror://gnome/sources/json-glib/${lib.versions.majorMinor finalAttrs.version}/json-glib-${finalAttrs.version}.tar.xz";
     hash = "sha256-VcXBQaVkJFuPj752mGY8h6RaczPCosVvBvgRq3OyEt0=";
   };
 
@@ -97,11 +97,13 @@ stdenv.mkDerivation rec {
     };
 
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "json-glib";
       versionPolicy = "odd-unstable";
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library providing (de)serialization support for the JavaScript Object Notation (JSON) format";
     homepage = "https://gitlab.gnome.org/GNOME/json-glib";
@@ -109,4 +111,4 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.gnome ];
     platforms = with lib.platforms; unix;
   };
-}
+})
