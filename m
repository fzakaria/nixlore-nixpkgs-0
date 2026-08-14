From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfishsound: 1.0.0 -> 1.0.1
Date: Fri, 14 Aug 2026 07:57:45 +0000
Message-ID: <552578.patch.85facaec8693@nixpkgs.nixlore.dev>
In-Reply-To: <552578@nixpkgs.nixlore.dev>
References: <552578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552578/commits/85facaec869342592fa91a71f47a84f0fbdf451e
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the three Debian patches: all are now merged upstream in 1.0.1

Upstream (gitlab.xiph.org/xiph/libfishsound), tag 1.0.1:
- Patch configure.ac to specify config macro dir
  https://gitlab.xiph.org/xiph/libfishsound/-/merge_requests/2
- flac: set vendor_string.length = 0
  https://gitlab.xiph.org/xiph/libfishsound/-/commit/9201079c51
- Fixed incompatible flac callback types
  https://gitlab.xiph.org/xiph/libfishsound/-/commit/4a9d94aec6
---
 pkgs/by-name/li/libfishsound/package.nix | 29 ++----------------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/li/libfishsound/package.nix b/pkgs/by-name/li/libfishsound/package.nix
index a0df69b7b2a2..87b37d951f19 100644
--- a/pkgs/by-name/li/libfishsound/package.nix
+++ b/pkgs/by-name/li/libfishsound/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   libvorbis,
   speex,
@@ -12,37 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfishsound";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchurl {
     url = "https://downloads.xiph.org/releases/libfishsound/libfishsound-${finalAttrs.version}.tar.gz";
-    sha256 = "1iz7mn6hw2wg8ljaw74f4g2zdj68ib88x4vjxxg3gjgc5z75f2rf";
+    sha256 = "sha256-A+sWAeIwatyIx3av3yEiF8ZUeZDS0PnKVE2tmoqdu48=";
   };
 
-  patches =
-    let
-      fetchDebPatch =
-        { name, hash }:
-        fetchpatch {
-          inherit name hash;
-          url = "https://salsa.debian.org/multimedia-team/libfishsound/-/raw/f25f31a13dd2ce008614427889b08e6f2222898f/debian/patches/${name}";
-        };
-    in
-    map fetchDebPatch [
-      {
-        name = "0001-Patch-configure.ac-to-specify-config-macro-dir.patch";
-        hash = "sha256-3cijMhgxqwFisc5nt8826QUwOqPI7H425QkDcjnD4iM=";
-      }
-      {
-        name = "0002-flac-set-vendor_string.length-0.patch";
-        hash = "sha256-8195rU9IAhFL3MgB4jLwtJv6BWgz22A38+RmIymIQoo=";
-      }
-      {
-        name = "0003-Fix-incompatible-flac-callback-types.patch";
-        hash = "sha256-BxG1hlThzhJ6VeGcsNpDEtVyKSJTLGFKeHFpFoXW54A=";
-      }
-    ];
-
   propagatedBuildInputs = [
     libvorbis
     speex
