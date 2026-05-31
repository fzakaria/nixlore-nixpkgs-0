From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadwaita: enable strictDeps and structuredAttrs
Date: Sun, 31 May 2026 12:07:21 +0000
Message-ID: <526316.patch.af378ce4063d@nixpkgs.nixlore.dev>
In-Reply-To: <526316@nixpkgs.nixlore.dev>
References: <526316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526316/commits/af378ce4063d3c05c8fff7af8dc2e981c581fe7a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libadwaita/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index 8f289c6e4977..49c62fc4a71d 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -53,8 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     gobject-introspection
     desktop-file-utils # for validate-desktop-file
+    appstream
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Ddocumentation=true"
   ]
@@ -63,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    appstream
     fribidi
   ];
 
@@ -127,6 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://gitlab.gnome.org/GNOME/libadwaita/-/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library to help with developing UI for mobile devices using GTK/GNOME";
