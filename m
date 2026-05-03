From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: fix gdk-pixbuf-loader on Darwin
Date: Sun, 03 May 2026 05:18:45 +0000
Message-ID: <516039.patch.fcb93515f3a1@nixpkgs.nixlore.dev>
In-Reply-To: <516039@nixpkgs.nixlore.dev>
References: <516039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516039/commits/fcb93515f3a15f8c196585d81d7d66e1fe0f5e0d
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, gdk-pixbuf-loader failed to load because it referred to
librsvg as `@rpath/librsvg-2.2.dylib` with no RPATH set, and wouldn't be
picked up by gdk-pixbuf because it assumes `.so` file extensions.

To reduce rebuilds, the patch is only applied on Darwin for now.
---
 ...ibrsvg-libpixbufloader-install-names.patch | 25 +++++++++++++++++++
 pkgs/by-name/li/librsvg/package.nix           |  8 ++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch

diff --git a/pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch b/pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch
new file mode 100644
index 000000000000..81aecaad8abe
--- /dev/null
+++ b/pkgs/by-name/li/librsvg/librsvg-libpixbufloader-install-names.patch
@@ -0,0 +1,25 @@
+--- a/gdk-pixbuf-loader/meson_install.py
++++ b/gdk-pixbuf-loader/meson_install.py
+@@ -13,6 +13,22 @@ if __name__ == '__main__':
+     argparse.add_argument('--cache-file', type=Path, metavar="PATH", help="module cache file to write")
+     argparse.add_argument('--show-cross-message', action='store_true', help="tell the user to run query-loaders manually")
+     args = argparse.parse_args()
++    if sys.platform in ['darwin', 'ios']:
++        modulepath = Path(args.moduledir).resolve()
++        prefix = modulepath.parent.parent.parent
++        location = modulepath
++        if 'DESTDIR' in os.environ:
++            location = Path(os.environ['DESTDIR']) / modulepath.relative_to('/')
++        oldfilepath = location / 'libpixbufloader_svg.dylib'
++        newfilename = 'libpixbufloader-svg.so'
++        newfilepath = location / newfilename
++        installfilepath = modulepath / 'libpixbufloader-svg.so'
++        librsvgpath = prefix / 'librsvg-2.2.dylib'
++        os.rename(oldfilepath.as_posix(), newfilepath.as_posix())
++        subprocess.run(
++            ['install_name_tool', '-id', installfilepath.as_posix(), newfilepath.as_posix()])
++        subprocess.run(
++            ['install_name_tool', '-change', '@rpath/librsvg-2.2.dylib', librsvgpath.as_posix(), newfilepath.as_posix()])
+ 
+     if not(args.show_cross_message or (args.queryloaders and args.moduledir and args.cache_file)):
+         argparse.print_help()
diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 297c1a0eae32..0500a7ee115b 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -65,6 +65,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-frRJsnIqdoAhNW9m3+4yAsIptU7U5qcM5AwJDpf/FvI=";
   };
 
+  # FIXME: This patch should be made unconditional the next time librsvg is
+  # updated.
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Rebased copy of https://gitlab.gnome.org/GNOME/gtk-osx/-/blob/2c1492036ff92d1c87d7b7a4c3c5a7a3f042f825/patches/librsvg-libpixbufloader-install-names.patch.
+    # Fixes https://gitlab.gnome.org/GNOME/librsvg/-/work_items/1161.
+    ./librsvg-libpixbufloader-install-names.patch
+  ];
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "librsvg-deps-${finalAttrs.version}";
