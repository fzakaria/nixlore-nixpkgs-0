From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nfs-ganesha: fix build with cmake >=4
Date: Fri, 10 Oct 2025 13:03:18 +0000
Message-ID: <450676.patch.1c46112341ed@nixpkgs.nixlore.dev>
In-Reply-To: <450676@nixpkgs.nixlore.dev>
References: <450676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450676/commits/1c46112341ed16177f0c327ffcff3d6adfe2cc73
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 6 +++++-
 pkgs/by-name/nt/ntirpc/package.nix      | 4 ++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 8825d169e0da..67851173cd49 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -87,7 +87,11 @@ stdenv.mkDerivation rec {
   ++ lib.optional useCeph ceph;
 
   postPatch = ''
-    substituteInPlace src/tools/mount.9P --replace "/bin/mount" "/usr/bin/env mount"
+    substituteInPlace src/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.6.3)" \
+      "cmake_minimum_required(VERSION 3.10)"
+
+    substituteInPlace src/tools/mount.9P --replace-fail "/bin/mount" "/usr/bin/env mount"
   '';
 
   postFixup = ''
diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index f88180473f2f..d1330e83c59e 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     "dev"
   ];
   postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.6.3)" \
+      "cmake_minimum_required(VERSION 3.10)"
+
     substituteInPlace ntirpc/netconfig.h --replace "/etc/netconfig" "$out/etc/netconfig"
     sed '1i#include <assert.h>' -i src/work_pool.c
   '';
