From: "vypxl" <thomas@vypxl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: allow cross compilation of rhash using mingw32
Date: Thu, 17 Jul 2025 08:10:45 +0000
Message-ID: <426028.patch.34c065c9dc79@nixpkgs.nixlore.dev>
In-Reply-To: <426028@nixpkgs.nixlore.dev>
References: <426028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426028/commits/34c065c9dc79d05008b5c5b0e1aac5fea1e296e5
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhash/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index 9daddbfce993..eac4975f926c 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -18,10 +18,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-3CW41ULdXoID4cOgrcG2j85tgIJ/sz5hU7A83qpuxf4=";
   };
 
-  patches = [
-    ./dont-fail-ln.patch
-    ./do-link-so.patch
-  ];
+  patches =
+    [
+      ./dont-fail-ln.patch
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
+      ./do-link-so.patch
+    ];
 
   nativeBuildInputs = [ which ];
   buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [ gettext ];
@@ -47,7 +50,7 @@ stdenv.mkDerivation rec {
       "install"
       "install-lib-headers"
     ]
-    ++ lib.optionals (!enableStatic) [
+    ++ lib.optionals (!enableStatic && !stdenv.hostPlatform.isWindows) [
       "install-lib-so-link"
     ];
 
