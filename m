From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.q6voiced: fix build
Date: Sat, 07 Nov 2026 02:35:31 +0000
Message-ID: <584247.patch.de53e9e5d7d7@nixpkgs.nixlore.dev>
In-Reply-To: <584247@nixpkgs.nixlore.dev>
References: <584247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584247/commits/de53e9e5d7d74201ff817acdf0dc795cc2f27f7d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q6/q6voiced/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/q6/q6voiced/package.nix b/pkgs/by-name/q6/q6voiced/package.nix
index 986599698f0a..776c24d3d432 100644
--- a/pkgs/by-name/q6/q6voiced/package.nix
+++ b/pkgs/by-name/q6/q6voiced/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   meson,
   ninja,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
   alsa-lib,
   dbus,
@@ -28,7 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     # point to /etc/q6voiced/q6voiced.conf at runtime
     "--datadir=/etc"
-  ];
+  ]
+  ++ lib.optionals (!systemdSupport) [ "-Dsystemd=disabled" ];
 
   nativeBuildInputs = [
     meson
@@ -36,11 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [
-    systemd
-    dbus
-    alsa-lib
-  ];
+  buildInputs =
+    lib.optionals systemdSupport [
+      systemd
+    ]
+    ++ [
+      dbus
+      alsa-lib
+    ];
 
   meta = {
     description = "Userspace daemon for the QDSP6 voice call audio driver";
