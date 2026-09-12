From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] wusel: 0.4.0 -> 0.5.0
Date: Sat, 12 Sep 2026 04:36:04 +0000
Message-ID: <562467.patch.c21e0e276731@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/c21e0e2767312d4b63270d9153bbedcdc2dddb8b
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nautilus extension now uses GDK (via gtk4) for the "copy internal link"
clipboard action, so its headers must be available at build time. nautilus
already propagates gtk4 transitively, but the dep is direct on our side.

https://github.com/itbh-at/wusel/releases/tag/v0.5.0
---
 pkgs/by-name/wu/wusel/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
index a5dea295a069..4a1474bc3e04 100644
--- a/pkgs/by-name/wu/wusel/package.nix
+++ b/pkgs/by-name/wu/wusel/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fuse3,
   glib,
+  gtk4,
   nautilus,
   pkg-config,
   copyDesktopItems,
@@ -14,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wusel";
-  version = "0.4.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -22,16 +23,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "itbh-at";
     repo = "wusel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3o8WKCzdVLJQPmADj3Q/ML9ooqNfH33sn3FP99xCKt0=";
+    hash = "sha256-etiFid3qrBSTulOf4+v9rTpVAsNxLxL3hIHHbnIO2CA=";
   };
 
-  cargoHash = "sha256-Ul5vAw2C2OFRHcmRnBh6UbRWDg8EEBEvBh4dGrnz7OU=";
+  cargoHash = "sha256-M5mC5nKxtccEP4o2q98bDebn8wg9RfaEf9USZJfKuN4=";
 
   buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "fuse" ];
 
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # The Nautilus extension's Makefile pulls in gtk4's headers via pkg-config
+    # (used for the GDK clipboard in the "copy internal link" action) but
+    # deliberately does not link against it — Nautilus already has GTK loaded.
+    # nautilus propagates it transitively, but the dep is direct on our side.
+    gtk4
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
