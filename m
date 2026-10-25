From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: fix compatibility with newer libxisf
Date: Sun, 25 Oct 2026 13:11:34 +0000
Message-ID: <578795.patch.92102d97ad98@nixpkgs.nixlore.dev>
In-Reply-To: <578795@nixpkgs.nixlore.dev>
References: <578795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578795/commits/92102d97ad982a81d9c7ebf94e515372bdf6fc14
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/libxisf-compat.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/si/siril/package.nix          |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/si/siril/libxisf-compat.patch

diff --git a/pkgs/by-name/si/siril/libxisf-compat.patch b/pkgs/by-name/si/siril/libxisf-compat.patch
new file mode 100644
index 000000000000..664ed087c5d6
--- /dev/null
+++ b/pkgs/by-name/si/siril/libxisf-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/src/io/SirilXISFReader.cpp b/src/io/SirilXISFReader.cpp
+index 895425943..ef968da93 100644
+--- a/src/io/SirilXISFReader.cpp
++++ b/src/io/SirilXISFReader.cpp
+@@ -45,7 +45,7 @@ extern "C" {
+ int siril_get_xisf_buffer(const char *filename, struct xisf_data *xdata) {
+ 	try {
+ 		LibXISF::XISFReader xisfReader;
+-		xisfReader.open(filename);
++		xisfReader.open(LibXISF::String(filename));
+ 
+ 		if (xisfReader.imagesCount() == 0) {
+ 			xisfReader.close();
+@@ -166,7 +166,7 @@ GdkPixbuf* get_thumbnail_from_xisf(char *filename, gchar **descr) {
+ 	gchar *description = NULL;
+ 	try {
+ 		LibXISF::XISFReader xisfReader;
+-		xisfReader.open(filename);
++		xisfReader.open(LibXISF::String(filename));
+ 
+ 		if (xisfReader.imagesCount() == 0) {
+ 			xisfReader.close();
diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 9648eba92f9b..52853929fddf 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-UgG/efOMVeQJ1r219YOPkgkPqEdaXJquqXyWZW0oWgI=";
   };
 
+  # needed for newer libxisf, can be removed with next version
+  patches = [ ./libxisf-compat.patch ];
+
   nativeBuildInputs = [
     meson
     ninja
