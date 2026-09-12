From: "Dr Serge" <git@random.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] wusel: add sqlite to buildInputs
Date: Sat, 12 Sep 2026 04:36:08 +0000
Message-ID: <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/e107847bfc724b037e0967376aa8c6bb5d17c6db
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wusel binary failed to link with "cannot find -lsqlite3".

nixpkgs' cargoSetupHook exports LIBSQLITE3_SYS_USE_PKG_CONFIG=1 for every
Rust build. That makes libsqlite3-sys' build script take the linked code
path instead of the bundled one, even though rusqlite is used with the
`bundled` feature: it probes for sqlite3 with pkg-config and, when the
probe fails, emits a bare `cargo:rustc-link-lib=dylib=sqlite3`. With no
system sqlite in scope there is no libsqlite3.so to resolve against and
the final link of the wusel binary fails.

Providing the system sqlite makes the pkg-config probe succeed, which
resolves the link.
---
 pkgs/by-name/wu/wusel/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
index 86a62a2fd7e2..e04c97284ea9 100644
--- a/pkgs/by-name/wu/wusel/package.nix
+++ b/pkgs/by-name/wu/wusel/package.nix
@@ -11,6 +11,7 @@
   copyDesktopItems,
   makeDesktopItem,
   nix-update-script,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -46,6 +47,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fuse3
     glib
     nautilus
+    # The crate graph uses `rusqlite` with the `bundled` feature, so SQLite
+    # itself is compiled from the vendored C amalgamation. However nixpkgs'
+    # cargoSetupHook exports `LIBSQLITE3_SYS_USE_PKG_CONFIG=1` for every Rust
+    # build, which makes libsqlite3-sys' build script take the *linked* code
+    # path instead of the bundled one: it then probes for sqlite3 with
+    # pkg-config and, when that fails, emits a bare
+    # `cargo:rustc-link-lib=dylib=sqlite3`. With no system sqlite in scope
+    # the final link of the `wusel` binary fails with "cannot find
+    # -lsqlite3".
+    #
+    # Providing the system sqlite makes the pkg-config probe succeed, which
+    # both resolves the link and gives the build a real libsqlite3 to link
+    # against.
+    sqlite
   ];
 
   # Linux-only: the FUSE mount, the Nautilus extension and the GNOME Shell
