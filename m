From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpdscribble: 0.24 -> 0.25
Date: Sun, 22 Mar 2026 02:50:21 +0000
Message-ID: <502095.patch.4bf98cdf8cc1@nixpkgs.nixlore.dev>
In-Reply-To: <502095@nixpkgs.nixlore.dev>
References: <502095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502095/commits/4bf98cdf8cc1e4ac186790b20ddc3372d477bf16
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdscribble/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mp/mpdscribble/package.nix b/pkgs/by-name/mp/mpdscribble/package.nix
index af9d85695815..435784a35f5b 100644
--- a/pkgs/by-name/mp/mpdscribble/package.nix
+++ b/pkgs/by-name/mp/mpdscribble/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   pkg-config,
   meson,
   ninja,
@@ -15,20 +14,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpdscribble";
-  version = "0.24";
+  version = "0.25";
 
   src = fetchurl {
     url = "https://www.musicpd.org/download/mpdscribble/${finalAttrs.version}/mpdscribble-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-9rTLp0izuH5wUnC0kjyOI+lMLgD+3VC+sUaNvi+yqOc=";
+    sha256 = "sha256-IPidlFv1F8TWi/d6d6NZ/bE4QqsSlejSHtp5vitbNc4=";
   };
 
-  # Fix build issue on darwin; to be removed after the next release
-  patches = [
-    (fetchpatch {
-      name = "remove-empty-static-lib.patch";
-      url = "https://github.com/MusicPlayerDaemon/mpdscribble/commit/0dbcea25c81f3fdc608f71ef71a9784679fee17f.patch";
-      sha256 = "sha256-3wLfQvbwx+OFrCl5vMV7Zps4e4iEYFhqPiVCo5hDqgw=";
-    })
+  mesonFlags = [
+    (lib.mesonOption "systemd_user_unit_dir" "etc/systemd/user")
+    (lib.mesonOption "systemd_system_unit_dir" "etc/systemd/system")
   ];
 
   postPatch = ''
