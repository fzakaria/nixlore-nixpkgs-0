From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: 1.36.0 -> 1.38.0
Date: Fri, 06 Mar 2026 21:51:35 +0000
Message-ID: <497370.patch.e0c64f816bee@nixpkgs.nixlore.dev>
In-Reply-To: <497370@nixpkgs.nixlore.dev>
References: <497370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497370/commits/e0c64f816bee9716b57f04cdfcf8e3cad4d0d2a7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/linux-mobile-broadband/libqmi/blob/1.38.0/NEWS
---
 pkgs/by-name/li/libqmi/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index 2b98864120d4..9496dfd36be8 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -5,8 +5,8 @@
   meson,
   ninja,
   pkg-config,
+  gi-docgen,
   gobject-introspection,
-  gtk-doc,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
   help2man,
@@ -26,20 +26,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libqmi";
-  version = "1.36.0";
+  version = "1.38.0";
 
   outputs = [
     "out"
     "dev"
-  ]
-  ++ lib.optional withIntrospection "devdoc";
+  ];
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mobile-broadband";
     repo = "libqmi";
     rev = finalAttrs.version;
-    hash = "sha256-cGNnw0vO/Hr9o/eIf6lLTsoGiEkTvZiArgO7tAc208U=";
+    hash = "sha256-bJbNfnKVJuhy/6EJgu5b7t6vxNTex/5heTzMzTzVREw=";
   };
 
   nativeBuildInputs = [
@@ -52,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     help2man
   ]
   ++ lib.optionals withIntrospection [
+    gi-docgen
     gobject-introspection
-    gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_43
   ]
