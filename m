From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync: 3.9.6.60027 -> 3.9.8.60034
Date: Sun, 01 Mar 2026 16:42:09 +0000
Message-ID: <495550.patch.c68ee5a53f0d@nixpkgs.nixlore.dev>
In-Reply-To: <495550@nixpkgs.nixlore.dev>
References: <495550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495550/commits/c68ee5a53f0dc4739d2a6b1921e797a60efb2dc0
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insync/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
index b9257b1a572b..415b9fe4a2d1 100644
--- a/pkgs/by-name/in/insync/package.nix
+++ b/pkgs/by-name/in/insync/package.nix
@@ -13,15 +13,14 @@
   xkeyboard_config,
   libthai,
   libsForQt5,
-  xz,
 }:
 
 let
   pname = "insync";
   # Find a binary from https://www.insynchq.com/downloads/linux
-  version = "3.9.6.60027";
-  web-archive-id = "20250502161201"; # upload via https://web.archive.org/save/
-  debian-dist = "trixie_amd64";
+  version = "3.9.8.60034";
+  web-archive-id = "20260301163242"; # upload via https://web.archive.org/save/
+  debian-dist = "forky_amd64";
   insync-pkg = stdenvNoCC.mkDerivation {
     pname = "${pname}-pkg";
     inherit version;
@@ -31,7 +30,7 @@ let
         "https://cdn.insynchq.com/builds/linux/${version}/insync_${version}-${debian-dist}.deb"
         "https://web.archive.org/web/${web-archive-id}/${builtins.elemAt urls 0}"
       ];
-      hash = "sha256-q1s4hFQTXjS9VmA6XETpsvEEES79b84y8zCZwpy3gKo=";
+      hash = "sha256-EeTp49so038/bEJ9P1ubPiSj7dKhGHtHmkV0ExMCmj0=";
     };
 
     nativeBuildInputs = [
@@ -46,7 +45,6 @@ let
       lz4
       libgcrypt
       libthai
-      xz
     ]
     ++ (with libsForQt5; [ qt5.qtvirtualkeyboard ]);
 
@@ -87,9 +85,6 @@ buildFHSEnv {
     # xkb configuration needed: https://github.com/NixOS/nixpkgs/issues/236365
     export XKB_CONFIG_ROOT=${xkeyboard_config}/share/X11/xkb/
 
-    # When using Ubuntu deb package, this might be needed for showing system tray icon.
-    # export XDG_CURRENT_DESKTOP=Unity
-
     # For debugging:
     # export QT_DEBUG_PLUGINS=1
 
