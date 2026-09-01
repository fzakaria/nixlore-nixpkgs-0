From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluesky-pds: increase upload limit
Date: Tue, 01 Sep 2026 13:41:10 +0000
Message-ID: <558799.patch.74973db57097@nixpkgs.nixlore.dev>
In-Reply-To: <558799@nixpkgs.nixlore.dev>
References: <558799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558799/commits/74973db57097f664bc3b7094067d5d1a597ae77c
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bluesky-pds.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/bluesky-pds.nix b/nixos/modules/services/web-apps/bluesky-pds.nix
index 65fee4772d29..785d0c2178db 100644
--- a/nixos/modules/services/web-apps/bluesky-pds.nix
+++ b/nixos/modules/services/web-apps/bluesky-pds.nix
@@ -33,7 +33,7 @@ let
           ${getExe pkgs.bluesky-pdsadmin} "$@"
     '';
 in
-# All defaults are from https://github.com/bluesky-social/pds/blob/0b5cd1179f4fcf2643e5ead5cf4ac56c5cdeda3b/installer.sh
+# All defaults are from https://github.com/bluesky-social/pds/blob/1010a4a9a8576678f6e840fe3e43561b922a8035/installer.sh
 {
   imports = [
     (lib.mkRenamedOptionModule [ "services" "pds" "enable" ] [ "services" "bluesky-pds" "enable" ])
@@ -74,7 +74,7 @@ in
 
           PDS_BLOB_UPLOAD_LIMIT = mkOption {
             type = types.str;
-            default = "104857600";
+            default = "314572800";
             description = "Size limit of uploaded blobs in bytes";
           };
 
