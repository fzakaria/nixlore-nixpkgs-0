From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tumbler: fix gdk-pixbuf hook with SVG thumbnails
Date: Sun, 25 Oct 2026 16:56:39 +0000
Message-ID: <578895.patch.8fb16d4f85a6@nixpkgs.nixlore.dev>
In-Reply-To: <578895@nixpkgs.nixlore.dev>
References: <578895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578895/commits/8fb16d4f85a63f97668f231a5d21d5e8760056bf
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdk-pixbuf needs to be in `nativeBuildInputs` in order to activate its
setup hook. `librsvg` is added automatically when it's in `buildInputs`,
so it doesn't need to be added using the `XDG_DATA_DIRS`.

Also adds `strictDeps` and `__structuredAttrs`
---
 pkgs/by-name/tu/tumbler/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tumbler/package.nix b/pkgs/by-name/tu/tumbler/package.nix
index c3da5643c3a7..ce59df57b018 100644
--- a/pkgs/by-name/tu/tumbler/package.nix
+++ b/pkgs/by-name/tu/tumbler/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "tumbler";
   version = "4.20.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "xfce";
@@ -40,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     xfce4-dev-tools
     wrapGAppsNoGuiHook
+    gdk-pixbuf # setup hook
   ];
 
   buildInputs = [
@@ -52,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgepub # optional EPUB thumbnailer support
     libgsf
     libopenraw
+    librsvg
     poppler # technically the glib binding
   ];
 
@@ -62,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeSearchPath "share" [
           libheif.out
           libjxl
-          librsvg
           webp-pixbuf-loader
         ]
       }"
