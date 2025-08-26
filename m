From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notify-sharp: remove
Date: Tue, 26 Aug 2025 01:45:34 +0000
Message-ID: <436972.patch.3a4fb5de9b4d@nixpkgs.nixlore.dev>
In-Reply-To: <436972@nixpkgs.nixlore.dev>
References: <436972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436972/commits/3a4fb5de9b4d7f5e405d154a3258058228826f9b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notify-sharp/package.nix | 49 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/no/notify-sharp/package.nix

diff --git a/pkgs/by-name/no/notify-sharp/package.nix b/pkgs/by-name/no/notify-sharp/package.nix
deleted file mode 100644
index 0871187848c6..000000000000
--- a/pkgs/by-name/no/notify-sharp/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  pkg-config,
-  autoreconfHook,
-  mono,
-  gtk-sharp-3_0,
-  dbus-sharp-1_0,
-  dbus-sharp-glib-1_0,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "notify-sharp";
-  version = "3.0.3";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "Archive";
-    repo = "notify-sharp";
-
-    rev = version;
-    sha256 = "1vm7mnmxdwrgy4mr07lfva8sa6a32f2ah5x7w8yzcmahaks3sj5m";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    mono
-    gtk-sharp-3_0
-    dbus-sharp-1_0
-    dbus-sharp-glib-1_0
-  ];
-
-  dontStrip = true;
-
-  postPatch = ''
-    sed -i 's#^[ \t]*DOCDIR=.*$#DOCDIR=$out/lib/monodoc#' ./configure.ac
-  '';
-
-  meta = with lib; {
-    description = "D-Bus for .NET";
-    platforms = platforms.linux;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c959b6fb2f88..0c28f5005327 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1605,6 +1605,7 @@ mapAliases {
   netbox_3_7 = throw "netbox 3.7 series has been removed as it was EOL"; # Added 2025-04-23
   nettools = net-tools; # Added 2025-06-11
   newt-go = fosrl-newt; # Added 2025-06-24
+  notify-sharp = throw "'notify-sharp' has been removed as it was unmaintained and depends on deprecated dbus-sharp versions"; # Added 2025-08-25
   nextcloud29 = throw ''
     Nextcloud v29 has been removed from `nixpkgs` as the support for is dropped
     by upstream in 2025-04. Please upgrade to at least Nextcloud v30 by declaring
