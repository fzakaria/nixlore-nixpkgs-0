From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] vips: don't build docs without introspection
Date: Sun, 29 Nov 2026 16:23:47 +0000
Message-ID: <595108.patch.acdcfc5bc0f0@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/acdcfc5bc0f07dc4ec45cc95f1d27effa2dc475a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The API reference is generated from the GIR data, meson fails with
"API reference requires introspection" when introspection is disabled.
Also only add gobject-introspection to nativeBuildInputs when needed.
---
 pkgs/by-name/vi/vips/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index f41b23795e65..7d4044d6ed36 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -47,7 +47,8 @@
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withDevDoc ?
-    !stdenv.hostPlatform.isDarwin
+    withIntrospection
+    && !stdenv.hostPlatform.isDarwin
     && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.isLinux),
 
@@ -89,11 +90,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     docbook-xsl-nons
-    gobject-introspection
     meson
     ninja
     pkg-config
   ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ]
   ++ lib.optionals withDevDoc [
     gi-docgen
   ];
