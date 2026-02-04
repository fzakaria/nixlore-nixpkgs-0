From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] xcbutilerrors: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:20 +0000
Message-ID: <486994.patch.abcb7426afd1@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/abcb7426afd1ef52b6235b7f72ad1994c25bc26a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ya/yambar/package.nix | 4 ++--
 pkgs/top-level/aliases.nix         | 1 +
 pkgs/top-level/all-packages.nix    | 1 -
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yambar/package.nix b/pkgs/by-name/ya/yambar/package.nix
index bbe16bc6462b..9fb56e898672 100644
--- a/pkgs/by-name/ya/yambar/package.nix
+++ b/pkgs/by-name/ya/yambar/package.nix
@@ -23,7 +23,7 @@
   wayland-scanner,
   xcbutil,
   libxcb-cursor,
-  xcbutilerrors,
+  libxcb-errors,
   libxcb-wm,
   waylandSupport ? true,
   x11Support ? true,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals x11Support [
     xcbutil
     libxcb-cursor
-    xcbutilerrors
+    libxcb-errors
     libxcb-wm
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3f8a9150421a..de7f9eb12531 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1909,6 +1909,7 @@ mapAliases {
   xcb-util-cursor = libxcb-cursor; # Added 2026-02-04
   xcb-util-cursor-HEAD = warnAlias "'xcb-util-cursor-HEAD' has been removed; use 'libxcb-cursor' instead" libxcb-cursor; # added 2026-01-12
   xcbutilcursor = libxcb-cursor; # Added 2026-02-04
+  xcbutilerrors = libxcb-errors; # Added 2026-02-04
   xcbutilimage = libxcb-image; # Added 2026-02-04
   xcbutilkeysyms = libxcb-keysyms; # Added 2026-02-04
   xcbutilrenderutil = libxcb-render-util; # Added 2026-02-04
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2cb5579ce90..09a87ff1841d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8856,7 +8856,6 @@ with pkgs;
   mkfontdir = mkfontscale;
   xcbproto = xcb-proto;
   xcbutil = libxcb-util;
-  xcbutilerrors = libxcb-errors;
 
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix { }).${version};
