From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-pam: disable audit when cross-compiling from non-linux
Date: Sat, 30 Aug 2025 14:48:56 +0000
Message-ID: <438635.patch.316b006bbd61@nixpkgs.nixlore.dev>
In-Reply-To: <438635@nixpkgs.nixlore.dev>
References: <438635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438635/commits/316b006bbd61a8163c169952569106ed5567929c
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The audit package requires linux headers for the build platform.
---
 pkgs/by-name/li/linux-pam/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index b8cc88f6e71c..954a601cbfdd 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -8,6 +8,7 @@
   gettext,
   ninja,
   audit,
+  linuxHeaders,
   libxcrypt,
   nixosTests,
   meson,
@@ -21,7 +22,10 @@
   docbook_xsl_ns,
   nix-update-script,
   withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  withAudit ? lib.meta.availableOn stdenv.hostPlatform audit,
+  withAudit ?
+    lib.meta.availableOn stdenv.hostPlatform audit
+    # cross-compilation only works from platforms with linux headers
+    && lib.meta.availableOn stdenv.buildPlatform linuxHeaders,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
