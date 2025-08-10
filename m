From: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nfs-ganesha: Coding style updates from review
Date: Sun, 10 Aug 2025 10:41:31 +0000
Message-ID: <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
In-Reply-To: <432492@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492/commits/49abca3fdee3a696410cbc755d65e4601fd6b82c
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Markus Kowalewski <markus.kowalewski@gmail.com>
---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index afeff6439196..8825d169e0da 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -59,8 +59,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals useDbus [
     "-DUSE_DBUS=ON"
     "-DDBUS_NO_PKGCONFIG=ON"
-    "-DDBUS_LIBRARY_DIRS=${dbus.lib}/lib"
-    "-DDBUS_INCLUDE_DIRS=${dbus.dev}/include/dbus-1.0\\;${dbus.lib}/lib/dbus-1.0/include"
+    "-DDBUS_LIBRARY_DIRS=${lib.getLib dbus}/lib"
+    "-DDBUS_INCLUDE_DIRS=${lib.getDev dbus}/include/dbus-1.0\\;${lib.getLib dbus}/lib/dbus-1.0/include"
     "-DDBUS_LIBRARIES=dbus-1"
   ];
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     flex
     sphinx
   ]
-  ++ lib.optional useDbus dbus.dev;
+  ++ lib.optional useDbus dbus;
 
   buildInputs = [
     acl
