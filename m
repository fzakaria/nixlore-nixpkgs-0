From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: enable strictDeps
Date: Wed, 12 Aug 2026 11:59:53 +0000
Message-ID: <551850.patch.095afe0094e8@nixpkgs.nixlore.dev>
In-Reply-To: <551850@nixpkgs.nixlore.dev>
References: <551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551850/commits/095afe0094e8b7e50d97431a0afc86e02ae26fea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 33 ++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 134896e1fee7..851fc0774d89 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   replaceVars,
   buildPackages,
+  bashNonInteractive,
   bzip2,
   curlMinimal,
   expat,
@@ -109,20 +110,24 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals buildDocs [ texinfo ]
     ++ lib.optionals qt5UI [ wrapQtAppsHook ];
 
-  buildInputs =
-    lib.optionals useSharedLibraries [
-      bzip2
-      curlMinimal
-      expat
-      libarchive
-      xz
-      zlib
-      libuv
-      rhash
-    ]
-    ++ lib.optional useOpenSSL openssl
-    ++ lib.optional cursesUI ncurses
-    ++ lib.optional qt5UI qtbase;
+  buildInputs = [
+    bashNonInteractive
+  ]
+  ++ lib.optionals useSharedLibraries [
+    bzip2
+    curlMinimal
+    expat
+    libarchive
+    xz
+    zlib
+    libuv
+    rhash
+  ]
+  ++ lib.optional useOpenSSL openssl
+  ++ lib.optional cursesUI ncurses
+  ++ lib.optional qt5UI qtbase;
+
+  strictDeps = true;
 
   # bootstrap is not autoconf and rejects --enable-static/--disable-shared
   # FIXME: rebuild avoidance, drop optionalDrvAttr in staging
