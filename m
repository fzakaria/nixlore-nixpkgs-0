From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] at-spi2-core: add X11 support flag
Date: Fri, 25 Jul 2025 18:59:06 +0000
Message-ID: <428426.patch.90da7745b290@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/90da7745b2907138f4f513a2d3af06235cacffb0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we should just omit the dependency on Darwin or what,
but this works…
---
 pkgs/by-name/at/at-spi2-core/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 461d2002ddf7..19b890776222 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -15,6 +15,7 @@
   dbus,
   glib,
   dconf,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
   libX11,
   libxml2,
   libXtst,
@@ -52,8 +53,10 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libX11
     libxml2
+  ]
+  ++ lib.optionals x11Support [
+    libX11
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
     libXtst
     libXi
@@ -81,6 +84,7 @@ stdenv.mkDerivation rec {
     # including the entire dbus closure in libraries linked with
     # the at-spi2-core libraries.
     "-Ddbus_daemon=/run/current-system/sw/bin/dbus-daemon"
+    (lib.mesonEnable "x11" x11Support)
   ]
   ++ lib.optionals systemdSupport [
     # Same as the above, but for dbus-broker
