From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: switch dependency on mpv to mpv-unwrapped
Date: Wed, 02 Dec 2026 18:56:47 +0000
Message-ID: <596761.patch.33887992e759@nixpkgs.nixlore.dev>
In-Reply-To: <596761@nixpkgs.nixlore.dev>
References: <596761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596761/commits/33887992e759c0087e64e6fdb84108849a5f5031
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f7e5562abb1c..38ced4556577 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchPypi,
   gobject-introspection,
-  mpv,
+  mpv-unwrapped,
   wrapGAppsHook3,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -65,7 +65,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--suffix"
     "PATH"
     ":"
-    (lib.makeBinPath [ mpv ])
+    (lib.makeBinPath [ mpv-unwrapped ])
   ];
 
   # needed for pystray to access appindicator using GI
