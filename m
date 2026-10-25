From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] planner: disable PostgreSQL database support
Date: Sun, 25 Oct 2026 16:14:12 +0000
Message-ID: <578874.patch.23a1795dfee5@nixpkgs.nixlore.dev>
In-Reply-To: <578874@nixpkgs.nixlore.dev>
References: <578874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578874/commits/23a1795dfee5fb60225a838ca3c003c666addf3d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to remove its dependency on libgda, which has been
effectively unmaintained upstream since December 2023 [1], which I find
problematic for a database client library.

[1] https://gitlab.gnome.org/GNOME/libgda/-/commits/master
---
 pkgs/by-name/pl/planner/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planner/package.nix b/pkgs/by-name/pl/planner/package.nix
index 7bc0b4887f43..b303e316b689 100644
--- a/pkgs/by-name/pl/planner/package.nix
+++ b/pkgs/by-name/pl/planner/package.nix
@@ -6,7 +6,6 @@
   gsettings-desktop-schemas,
   glib,
   gtk3,
-  libgda5,
   libxml2,
   libxslt,
   makeWrapper,
@@ -45,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libgda5
     libxml2
     libxslt
     glib
@@ -53,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
   ];
 
+  mesonFlags = [
+    (lib.mesonEnable "database-gda" false)
+  ];
+
   postInstall = ''
     wrapProgram $out/bin/planner \
       --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/planner-${finalAttrs.version}"
