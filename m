From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] reiserfsprogs: drop
Date: Thu, 13 Nov 2025 14:19:33 +0000
Message-ID: <461260.patch.8f8e74fd27e7@nixpkgs.nixlore.dev>
In-Reply-To: <461260@nixpkgs.nixlore.dev>
References: <461260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461260/commits/8f8e74fd27e7ff047bfc3e6d7fbf01f9ddf5ad04
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gparted/package.nix           |  2 -
 pkgs/by-name/re/reiserfsprogs/package.nix     | 39 -------------------
 .../python-modules/blivet/default.nix         |  2 -
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/re/reiserfsprogs/package.nix

diff --git a/pkgs/by-name/gp/gparted/package.nix b/pkgs/by-name/gp/gparted/package.nix
index 9b492e9f9b69..2f62aff4e2dc 100644
--- a/pkgs/by-name/gp/gparted/package.nix
+++ b/pkgs/by-name/gp/gparted/package.nix
@@ -35,7 +35,6 @@
   lvm2,
   nilfs-utils,
   ntfs3g,
-  reiserfsprogs,
   udftools,
   xfsprogs,
   xfsdump,
@@ -97,7 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     lvm2
     nilfs-utils
     ntfs3g
-    reiserfsprogs
     udftools
     xfsprogs
     xfsdump
diff --git a/pkgs/by-name/re/reiserfsprogs/package.nix b/pkgs/by-name/re/reiserfsprogs/package.nix
deleted file mode 100644
index 68aaafcf0318..000000000000
--- a/pkgs/by-name/re/reiserfsprogs/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libuuid,
-  autoreconfHook,
-  e2fsprogs,
-  acl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "reiserfsprogs";
-  version = "3.6.27";
-
-  src = fetchurl {
-    url = "https://www.kernel.org/pub/linux/kernel/people/jeffm/reiserfsprogs/v${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-DpW2f6d0ajwtWRRem5wv60pr5ShT6DtJexgurlCOYuM=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    libuuid
-    e2fsprogs
-    acl
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-std=gnu90"
-    "-D_GNU_SOURCE"
-  ];
-
-  meta = {
-    inherit version;
-    homepage = "http://www.namesys.com/";
-    description = "ReiserFS utilities";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index dd433a46b892..f13e9190c551 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -20,7 +20,6 @@
   f2fs-tools,
   ntfs3g,
   btrfs-progs,
-  reiserfsprogs,
   mdadm,
   lvm2,
   gfs2-utils,
@@ -76,7 +75,6 @@ buildPythonPackage rec {
     f2fs-tools
     ntfs3g
     btrfs-progs
-    reiserfsprogs
     mdadm
     lvm2
     gfs2-utils
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7dfe86967e25..0f5822f7fbb1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1431,6 +1431,7 @@ mapAliases {
   redocly-cli = throw "'redocly-cli' has been renamed to/replaced by 'redocly'"; # Converted to throw 2025-10-27
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
   redshift-plasma-applet = throw "'redshift-plasma-applet' has been removed as it is obsolete and lacks maintenance upstream."; # Added 2025-11-09
+  reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
   remotebox = throw "remotebox has been removed because it was unmaintained and broken for a long time"; # Added 2025-09-11
   resp-app = throw "'resp-app' has been replaced by 'redisinsight'"; # Added 2025-12-17
   responsively-app = throw "'responsively-app' has been removed due to lack of maintenance upstream."; # Added 2025-06-25
