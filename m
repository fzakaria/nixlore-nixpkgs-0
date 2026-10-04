From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libunity: drop
Date: Sun, 04 Oct 2026 14:58:20 +0000
Message-ID: <570175.patch.fc72db288449@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175/commits/fc72db288449e6551dc930b3e335369411211733
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libunity/fix-vala.patch | 12 ----
 pkgs/by-name/li/libunity/package.nix    | 75 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 1 insertion(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/li/libunity/fix-vala.patch
 delete mode 100644 pkgs/by-name/li/libunity/package.nix

diff --git a/pkgs/by-name/li/libunity/fix-vala.patch b/pkgs/by-name/li/libunity/fix-vala.patch
deleted file mode 100644
index 555c2ad7bcb0..000000000000
--- a/pkgs/by-name/li/libunity/fix-vala.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/protocol/protocol-icon.vala	2013-08-27 12:53:57 +0000
-+++ b/protocol/protocol-icon.vala	2021-04-13 22:34:41 +0000
-@@ -185,7 +185,7 @@
-   }
- 
-   /* Added to GIcon interface in 2.37 */
--  private Variant serialize ()
-+  private Variant? serialize ()
-   {
-     Variant? ret = null;
-     return ret;
-
diff --git a/pkgs/by-name/li/libunity/package.nix b/pkgs/by-name/li/libunity/package.nix
deleted file mode 100644
index 2aa39b5e3ba1..000000000000
--- a/pkgs/by-name/li/libunity/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  pkg-config,
-  glib,
-  vala,
-  dee,
-  gobject-introspection,
-  libdbusmenu,
-  gtk3,
-  intltool,
-  python3,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "libunity";
-  version = "7.1.4-unstable-2021-02-01";
-
-  outputs = [
-    "out"
-    "dev"
-    "py"
-  ];
-
-  # Obtained from https://git.launchpad.net/ubuntu/+source/libunity/log/
-  src = fetchgit {
-    url = "https://git.launchpad.net/ubuntu/+source/libunity";
-    rev = "import/7.1.4+19.04.20190319-5";
-    sha256 = "LHUs6kl1srS6Xektx+jmm4SXLR47VuQ9IhYbBxf2Wc8=";
-  };
-
-  patches = [
-    # Fix builf with latest Vala
-    # https://code.launchpad.net/~jtojnar/libunity/libunity
-    # Did not send upstream because Ubuntu is stuck on Vala 0.48.
-    ./fix-vala.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gobject-introspection
-    intltool
-    pkg-config
-    python3
-    vala
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    dee
-    libdbusmenu
-  ];
-
-  preConfigure = ''
-    intltoolize
-  '';
-
-  configureFlags = [
-    "--with-pygi-overrides-dir=${placeholder "py"}/${python3.sitePackages}/gi/overrides"
-  ];
-
-  meta = {
-    description = "Library for instrumenting and integrating with all aspects of the Unity shell";
-    homepage = "https://launchpad.net/libunity";
-    license = lib.licenses.lgpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c26d8f45c984..31ee3e204499 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1459,6 +1459,7 @@ mapAliases {
   libubox-wolfssl = throw "'libubox-wolfssl' has been removed, use 'libubox' or 'libubox-mbedtls'"; # Added 2026-03-29
   libuinputplus = throw "'libuinputplus' has been removed, as it was unmaintained upstream since 2021, no longer builds, and is no longer used by anything"; # Added 2025-11-02
   libunique = throw "'libunique' has been removed, as it depended on the deprecated GTK2 engine."; # Added 2026-08-11
+  libunity = throw "'libunity' has been removed as it is no longer required and is unmaintained"; # Added 2026-10-04
   libva1 = throw "'libva1' has been removed, as it is no longer required. Please use libva."; # Added 2026-05-14
   libva1-minimal = throw "'libva1-minimal' has been removed, as it is no longer required. Please use libva-minimal."; # Added 2026-05-14
   libviper = throw "'libviper' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
