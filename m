From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libid3tag: 0.16.3 -> 0.16.4
Date: Mon, 09 Mar 2026 20:24:58 +0000
Message-ID: <498343.patch.4563829b7da8@nixpkgs.nixlore.dev>
In-Reply-To: <498343@nixpkgs.nixlore.dev>
References: <498343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498343/commits/4563829b7da8a9209ddaf1b18cc25a5fab78d06d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://codeberg.org/tenacityteam/libid3tag/commit/fff52d4e27a6f8e3a714bd304e4258d9e1b0dad8
---
 pkgs/by-name/li/libid3tag/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libid3tag/package.nix b/pkgs/by-name/li/libid3tag/package.nix
index 97e9f1a76e70..51cae4dba3e0 100644
--- a/pkgs/by-name/li/libid3tag/package.nix
+++ b/pkgs/by-name/li/libid3tag/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  fetchpatch,
   cmake,
   gperf,
   zlib,
@@ -10,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libid3tag";
-  version = "0.16.3";
+  version = "0.16.4";
 
   outputs = [
     "out"
@@ -21,18 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tenacityteam";
     repo = "libid3tag";
     rev = finalAttrs.version;
-    hash = "sha256-6/49rk7pmIpJRj32WmxC171NtdIOaMNhX8RD7o6Jbzs=";
+    hash = "sha256-v3tvZmQE6G8Xsk+eluVtlou0Nyhyaisv0UclivQBi28=";
   };
 
-  patches = [
-    # Fix the build with CMake 4.
-    (fetchpatch {
-      name = "libid3tag-fix-cmake-4.patch";
-      url = "https://codeberg.org/tenacityteam/libid3tag/commit/eee94b22508a066f7b9bc1ae05d2d85982e73959.patch";
-      hash = "sha256-OAdMapNr8qpvXZqNOZ3LUHQ1H79zD1rvzrVksqmz6dU=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace packaging/id3tag.pc.in \
       --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@"
