From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] harfbuzz: enable strictDeps
Date: Fri, 20 Nov 2026 13:27:34 +0000
Message-ID: <590860.patch.c0b7ceec3cdc@nixpkgs.nixlore.dev>
In-Reply-To: <590860@nixpkgs.nixlore.dev>
References: <590860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590860/commits/c0b7ceec3cdcbeea9902c71f8adef03a800a3eb4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harfbuzz/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 6cf181365a8e..90bc134b5a57 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -106,12 +106,14 @@ stdenv.mkDerivation (finalAttrs: {
     docbook-xsl-nons
     docbook_xml_dtd_43
   ]
-  ++ lib.optional withIntrospection gobject-introspection
-  ++ lib.optional withCairo cairo;
+  ++ lib.optional withIntrospection gobject-introspection;
 
   buildInputs = [
     glib
     freetype
+  ]
+  ++ lib.optionals withCairo [
+    cairo
   ];
 
   propagatedBuildInputs =
@@ -121,6 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
       harfbuzz
     ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   # test_native_coretext_variations depends on the system fonts.
