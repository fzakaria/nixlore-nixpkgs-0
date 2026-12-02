From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadwaita: don't use prebuilt style from source tarball
Date: Wed, 02 Dec 2026 09:48:18 +0000
Message-ID: <596524.patch.aac5fe097408@nixpkgs.nixlore.dev>
In-Reply-To: <596524@nixpkgs.nixlore.dev>
References: <596524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596524/commits/aac5fe0974086019b5f91014d93a7a99eb868307
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libadwaita includes a prebuilt `gtk.css` in the source tarball since
version 1.10.0 [1].

Building the style from source is preferable in my opinion because it
makes patches to the corresponding parts of the source actually apply.

[1] https://gitlab.gnome.org/GNOME/libadwaita/-/commit/8d9e380cf9e817a221c74b474cb591668c76c284
---
 pkgs/by-name/li/libadwaita/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index b6c6f5f3bfda..d6b527b88356 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -38,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sb9WI5Jp0QGmORrUVTyRDv+cxhcLgDkWQFR372CmbIQ=";
   };
 
+  # Remove prebuilt style included in source tarball since 1.10.0
+  postPatch = ''
+    rm src/stylesheet/gtk.css
+  '';
+
   depsBuildBuild = [
     pkg-config
   ];
