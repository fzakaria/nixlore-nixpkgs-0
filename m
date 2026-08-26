From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyper8: fix build failure on `*-linux` platforms
Date: Wed, 26 Aug 2026 23:24:09 +0000
Message-ID: <556857.patch.4cf7ef42d69a@nixpkgs.nixlore.dev>
In-Reply-To: <556857@nixpkgs.nixlore.dev>
References: <556857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556857/commits/4cf7ef42d69a1a51077f96ae9a36db569181cec3
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* explicitly define openssl libraries rather than depend on system
* building/compiling this package using `rustPlatform` requires wiring
  up these dependencies -- pkg-config, glib, gtk3, libsoup_3,
  webkitgtk_4_1 -- during build phase on linux. However, it's not
  required on darwin systems. In fact the entire derivation will compile
  on darwin without `depsBuildBuild` defined.

Resolves: #556831
---
 pkgs/by-name/hy/hyper8/package.nix | 32 +++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyper8/package.nix b/pkgs/by-name/hy/hyper8/package.nix
index f957d25de8b8..93de0dd12ff4 100644
--- a/pkgs/by-name/hy/hyper8/package.nix
+++ b/pkgs/by-name/hy/hyper8/package.nix
@@ -2,6 +2,14 @@
   lib,
   rustPlatform,
   fetchFromCodeberg,
+  versionCheckHook,
+  stdenv,
+  openssl,
+  pkg-config,
+  glib,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -15,9 +23,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-pvtQPL/hPgoKDLYWC/IL04db7Q/FUlgiExthu4xBQEw=";
   };
 
+  cargoHash = "sha256-AQAWGmzixDFfL7wqJJXCvNSYojVtYHRP0zqdj0C8JRE=";
+
   __structuredAttrs = true;
 
-  cargoHash = "sha256-AQAWGmzixDFfL7wqJJXCvNSYojVtYHRP0zqdj0C8JRE=";
+  env = {
+    OPENSSL_DIR = lib.getDev openssl;
+    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    glib
+    gtk3
+    libsoup_3
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+    webkitgtk_4_1 # broken on darwin systems
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     homepage = "https://hyper8.org";
