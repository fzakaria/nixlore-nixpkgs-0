From: "SaltyKitkat" <sunk67188@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update xfstests
Date: Sun, 21 Sep 2025 15:15:03 +0000
Message-ID: <444992.patch.27addfafb84f@nixpkgs.nixlore.dev>
In-Reply-To: <444992@nixpkgs.nixlore.dev>
References: <444992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444992/commits/27addfafb84f15d37cc3e6abdf2933cf5202e8c3
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfstests/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 6e3fa6fdb484..003c2fc3f409 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -11,17 +11,20 @@
   fetchzip,
   fio,
   gawk,
+  gdbm,
   keyutils,
   killall,
   lib,
   libaio,
   libcap,
   libtool,
+  liburing,
   libuuid,
   libxfs,
   lvm2,
   openssl,
   perl,
+  pkg-config,
   procps,
   quota,
   time,
@@ -34,23 +37,26 @@
 
 stdenv.mkDerivation rec {
   pname = "xfstests";
-  version = "2023.05.14";
+  version = "2025.09.07";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/snapshot/xfstests-dev-v${version}.tar.gz";
-    hash = "sha256-yyjY9Q3eUH+q+o15zFUjOcNz1HpXPCwdcxWXoycOx98=";
+    hash = "sha256-7nNs0otveEHJTMSlMfwdRB9mYKasxioockSLOXysylI=";
   };
 
   nativeBuildInputs = [
     autoconf
     automake
     libtool
+    gdbm
+    pkg-config
   ];
   buildInputs = [
     acl
     attr
     gawk
     libaio
+    liburing
     libuuid
     libxfs
     openssl
