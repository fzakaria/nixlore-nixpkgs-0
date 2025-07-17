From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcanberra: use availability check for systemd
Date: Thu, 17 Jul 2025 13:12:19 +0000
Message-ID: <426101.patch.a8e3abe07f23@nixpkgs.nixlore.dev>
In-Reply-To: <426101@nixpkgs.nixlore.dev>
References: <426101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426101/commits/a8e3abe07f2335d2f9677d1e6824b47fb4c99d73
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd isn't available on all Linux platforms, so we should use a
more accurate check than just isLinux for optional systemd
dependencies.
---
 pkgs/by-name/li/libcanberra/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 524a5cb908e7..6f54155a265f 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -12,6 +12,7 @@
   gst_all_1,
   libvorbis,
   libcap,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
   withAlsa ? stdenv.hostPlatform.isLinux,
   alsa-lib,
@@ -45,10 +46,8 @@ stdenv.mkDerivation rec {
     ])
     ++ lib.optional (gtkSupport == "gtk2") gtk2-x11
     ++ lib.optional (gtkSupport == "gtk3") gtk3-x11
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libcap
-      systemd
-    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux libcap
+    ++ lib.optional withSystemd systemd
     ++ lib.optional withAlsa alsa-lib;
 
   configureFlags =
