From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gio-sharp: drop
Date: Tue, 11 Aug 2026 00:01:49 +0000
Message-ID: <551309.patch.01c32bc99f2c@nixpkgs.nixlore.dev>
In-Reply-To: <551309@nixpkgs.nixlore.dev>
References: <551309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551309/commits/01c32bc99f2c41632c6da38771157c29ed9fb728
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk-sharp-beans provides extra functionality for gtk# 2, which is being
removed from nixpkgs. additionally, it has been archived upstream
since april 2020 and was unused in nixpkgs other than the now-removed
gtk-sharp-beans.
---
 pkgs/by-name/gi/gio-sharp/package.nix | 50 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gio-sharp/package.nix

diff --git a/pkgs/by-name/gi/gio-sharp/package.nix b/pkgs/by-name/gi/gio-sharp/package.nix
deleted file mode 100644
index 91cc90bdc3ac..000000000000
--- a/pkgs/by-name/gi/gio-sharp/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  which,
-  pkg-config,
-  mono,
-  glib,
-  gtk-sharp-2_0,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gio-sharp";
-  version = "0.3";
-
-  src = fetchFromGitHub {
-    owner = "mono";
-    repo = "gio-sharp";
-
-    rev = finalAttrs.version;
-    sha256 = "13pc529pjabj7lq23dbndc26ssmg5wkhc7lfvwapm87j711m0zig";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    which
-  ];
-  buildInputs = [
-    mono
-    glib
-    gtk-sharp-2_0
-  ];
-
-  dontStrip = true;
-
-  prePatch = ''
-    ./autogen-2.22.sh
-  '';
-
-  meta = {
-    description = "GIO API bindings";
-    homepage = "https://github.com/mono/gio-sharp";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 74a2b4ab704f..52a1816d8275 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -957,6 +957,7 @@ mapAliases {
   gimp3 = gimp; # Added 2025-10-03
   gimp3-with-plugins = gimp-with-plugins; # Added 2025-10-03
   gimp3Plugins = gimpPlugins; # Added 2025-10-03
+  gio-sharp = throw "'gio-sharp' has been removed as it depended on the deprecated GTK 2 engine via Gtk# 2."; # Added 2026-08-10
   gitAndTools = throw "gitAndTools has been removed, as the packages are now available at the top level"; # Converted to throw 2025-10-26
   gitfs = throw "'gitfs' has been removed, as it is broken and unmaintained upstream"; # Added 2026-05-22
   gitversion = throw "'gitversion' has been removed because it produced a broken build and was unmaintained"; # Added 2025-08-30
