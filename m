From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] rhythmbox: Switch to girepository-2.0
Date: Sun, 02 Nov 2025 20:05:41 +0000
Message-ID: <457894.patch.2f8e193a7470@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/2f8e193a7470fd872c788d4c3a4579e282d71cc6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/rhythmbox/-/issues/2113
---
 pkgs/by-name/rh/rhythmbox/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
index 1bdd2929bb7a..7abed9274243 100644
--- a/pkgs/by-name/rh/rhythmbox/package.nix
+++ b/pkgs/by-name/rh/rhythmbox/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchpatch,
   pkg-config,
   meson,
   ninja,
@@ -46,6 +47,21 @@ stdenv.mkDerivation rec {
     sha256 = "IBaoqNKpWcB6RnrJaCxu1gW6iIP7dgQQ1otoq4ON+fI=";
   };
 
+  patches = [
+    # Add support for girepository 2.0
+    # https://gitlab.gnome.org/GNOME/rhythmbox/-/issues/2113
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/rhythmbox/-/commit/0cc5960f8ae516967515554eaa89faa9796701c5.patch";
+      hash = "sha256-IAOaQBDCyRkzzrxwdYQKm8Si8sn5yeBFWqKbe5mUU6k=";
+    })
+  ];
+
+  postPatch = ''
+    # We backported girepository-2.0 support to libpeas 1.36
+    substituteInPlace meson.build \
+      --replace-fail "and libpeas.version() > '1.36'" ""
+  '';
+
   nativeBuildInputs = [
     pkg-config
     meson
