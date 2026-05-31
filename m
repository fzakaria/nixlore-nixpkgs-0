From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obexfs: drop
Date: Sun, 31 May 2026 09:36:33 +0000
Message-ID: <526270.patch.8eea5df8373b@nixpkgs.nixlore.dev>
In-Reply-To: <526270@nixpkgs.nixlore.dev>
References: <526270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526270/commits/8eea5df8373bded6421ce2d4e35c06c6134d6195
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obexfs/package.nix | 33 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/ob/obexfs/package.nix

diff --git a/pkgs/by-name/ob/obexfs/package.nix b/pkgs/by-name/ob/obexfs/package.nix
deleted file mode 100644
index bf7acd56bb8b..000000000000
--- a/pkgs/by-name/ob/obexfs/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  bluez,
-  fuse,
-  obexftp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obexfs";
-  version = "0.12";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/openobex/obexfs-${finalAttrs.version}.tar.gz";
-    sha256 = "1g3krpygk6swa47vbmp9j9s8ahqqcl9ra8r25ybgzv2d9pmjm9kj";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    fuse
-    obexftp
-    bluez
-  ];
-
-  meta = {
-    homepage = "http://dev.zuckschwerdt.org/openobex/wiki/ObexFs";
-    description = "Tool to mount OBEX-based devices (such as Bluetooth phones)";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.lgpl2Plus;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c3abc83ee188..2fc613a12479 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1598,6 +1598,7 @@ mapAliases {
   oam-tools = throw "'oam-tools' has been become part of amass"; # Added 2025-12-21
   oathToolkit = throw "'oathToolkit' has been renamed to/replaced by 'oath-toolkit'"; # Converted to throw 2025-10-27
   obb = throw "obb has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
+  obexfs = throw "'obexfs'  has been removed as it was unmaintained upstream"; # Added 2026-05-31
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived. Please see https://github.com/vilhalmer/oguri#notice-unmaintained for upstream's suggested replacements."; # Added 2026-05-04
