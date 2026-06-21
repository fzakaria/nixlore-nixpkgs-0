From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bindfs: 1.18.1 -> 1.18.4
Date: Sun, 21 Jun 2026 09:24:30 +0000
Message-ID: <533862.patch.5147d81a5c58@nixpkgs.nixlore.dev>
In-Reply-To: <533862@nixpkgs.nixlore.dev>
References: <533862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533862/commits/5147d81a5c5813b08631af9f8235d950b7c444b7
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bindfs/package.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bi/bindfs/package.nix b/pkgs/by-name/bi/bindfs/package.nix
index fb6eeba43b53..bb7d4f142ea5 100644
--- a/pkgs/by-name/bi/bindfs/package.nix
+++ b/pkgs/by-name/bi/bindfs/package.nix
@@ -10,26 +10,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.18.1";
+  version = "1.18.4";
   pname = "bindfs";
 
   src = fetchurl {
     url = "https://bindfs.org/downloads/bindfs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-KnBk2ZOl8lXFLXI4XvFONJwTG8RBlXZuIXNCjgbSef0=";
+    hash = "sha256-MmbQqreHqTKLuw7VYaNx4Z8f8HcnPmaEypKpD+2y/iQ=";
   };
 
-  patches = [
-    # This commit fixes macfuse support but breaks fuse support
-    # The condition to include `uint32_t position` in bindfs_setxattr and bindfs_getxattr
-    # is wrong, leading to -Wincompatible-function-pointer-types
-    # https://github.com/mpartel/bindfs/issues/169
-    (fetchpatch {
-      url = "https://github.com/mpartel/bindfs/commit/3293dc98e37eed0fb0cbfcbd40434d3c37c69480.patch";
-      hash = "sha256-dtjvSJTS81R+sksl7n1QiyssseMQXPlm+LJYZ8/CESQ=";
-      revert = true;
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -48,7 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "FUSE filesystem for mounting a directory to another location";
     homepage = "https://bindfs.org";
     license = lib.licenses.gpl2Only;
+    mainProgram = "bindfs";
     maintainers = with lib.maintainers; [
+      fidgetingbits
       lovesegfault
     ];
     platforms = lib.platforms.unix;
