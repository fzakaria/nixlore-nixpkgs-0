From: "Tomoaki Kawada" <kawada@kmckk.co.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glib: remove Python `packaging` dependency
Date: Tue, 28 Apr 2026 06:56:31 +0000
Message-ID: <514333.patch.fccd0e1afe8c@nixpkgs.nixlore.dev>
In-Reply-To: <514333@nixpkgs.nixlore.dev>
References: <514333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514333/commits/fccd0e1afe8c006788f8de1c3c5b1d7db9f705b2
X-GitHub-Login: kawadakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is no longer required since glib v2.28.1.

<https://gitlab.gnome.org/GNOME/glib/-/commit/41d34f497661df6f04f6cee9c752ab487629b9dd>
---
 pkgs/by-name/gl/glib/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index d504331900ce..bda47189cd2f 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -9,7 +9,6 @@
   pkg-config,
   perl,
   python3,
-  python3Packages,
   libiconv,
   zlib,
   libffi,
@@ -193,8 +192,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     perl
     python3
-    python3Packages.packaging # mostly used to make meson happy
-    python3Packages.wrapPython # for patchPythonScript
     gettext
     libxslt
   ]
@@ -295,11 +292,6 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  preFixup = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-    buildPythonPath ${python3Packages.packaging}
-    patchPythonScript "$dev/share/glib-2.0/codegen/utils.py"
-  '';
-
   # Move man pages to the same output as their binaries (needs to be
   # done after preFixupHooks which moves man pages too - in
   # _multioutDocs)
