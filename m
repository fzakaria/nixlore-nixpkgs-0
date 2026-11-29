From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: 1.4.4 -> 1.4.5
Date: Sun, 29 Nov 2026 14:06:38 +0000
Message-ID: <595043.patch.8bb02f858b7a@nixpkgs.nixlore.dev>
In-Reply-To: <595043@nixpkgs.nixlore.dev>
References: <595043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595043/commits/8bb02f858b7ab4e6fe239c38f2f7f046a8d2768a
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/libxisf-compat.patch | 22 ----------------------
 pkgs/by-name/si/siril/package.nix          |  7 ++-----
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/si/siril/libxisf-compat.patch

diff --git a/pkgs/by-name/si/siril/libxisf-compat.patch b/pkgs/by-name/si/siril/libxisf-compat.patch
deleted file mode 100644
index 664ed087c5d6..000000000000
--- a/pkgs/by-name/si/siril/libxisf-compat.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/io/SirilXISFReader.cpp b/src/io/SirilXISFReader.cpp
-index 895425943..ef968da93 100644
---- a/src/io/SirilXISFReader.cpp
-+++ b/src/io/SirilXISFReader.cpp
-@@ -45,7 +45,7 @@ extern "C" {
- int siril_get_xisf_buffer(const char *filename, struct xisf_data *xdata) {
- 	try {
- 		LibXISF::XISFReader xisfReader;
--		xisfReader.open(filename);
-+		xisfReader.open(LibXISF::String(filename));
- 
- 		if (xisfReader.imagesCount() == 0) {
- 			xisfReader.close();
-@@ -166,7 +166,7 @@ GdkPixbuf* get_thumbnail_from_xisf(char *filename, gchar **descr) {
- 	gchar *description = NULL;
- 	try {
- 		LibXISF::XISFReader xisfReader;
--		xisfReader.open(filename);
-+		xisfReader.open(LibXISF::String(filename));
- 
- 		if (xisfReader.imagesCount() == 0) {
- 			xisfReader.close();
diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 52853929fddf..3aad18706b61 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -40,18 +40,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitLab {
     owner = "free-astro";
     repo = "siril";
     tag = finalAttrs.version;
-    hash = "sha256-UgG/efOMVeQJ1r219YOPkgkPqEdaXJquqXyWZW0oWgI=";
+    hash = "sha256-tPk1Dm545J2aAlAFwGtxLcAq0MsxJGCRBY2VaEh/1js=";
   };
 
-  # needed for newer libxisf, can be removed with next version
-  patches = [ ./libxisf-compat.patch ];
-
   nativeBuildInputs = [
     meson
     ninja
