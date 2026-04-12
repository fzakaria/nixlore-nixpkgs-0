From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] systemd: remove gnutar
Date: Sun, 12 Apr 2026 17:38:24 +0000
Message-ID: <509324.patch.db6719e99e72@nixpkgs.nixlore.dev>
In-Reply-To: <509324@nixpkgs.nixlore.dev>
References: <509324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509324/commits/db6719e99e72df9e613bdc44f49e25d7e184ff29
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd doesn't rely on tar anymore and instead uses libarchive for
this.
---
 pkgs/os-specific/linux/systemd/default.nix | 27 ----------------------
 1 file changed, 27 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 019234beb9a9..db61ced0f25e 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -38,7 +38,6 @@
   libgpg-error,
   libidn2,
   curl,
-  gnutar,
   gnupg,
   zlib,
   xz,
@@ -608,29 +607,6 @@ stdenv.mkDerivation (finalAttrs: {
           replacement = "\\\"${gnupg}/bin/gpg\\\"";
           where = [ "src/import/pull-common.c" ];
         }
-        {
-          search = "\"tar\"";
-          replacement = "\\\"${gnutar}/bin/tar\\\"";
-          where = [
-            "src/import/export-tar.c"
-            "src/import/import-tar.c"
-          ];
-          ignore = [
-            # occurrences here refer to the tar sub command
-            "src/sysupdate/sysupdate-resource.c"
-            "src/sysupdate/sysupdate-transfer.c"
-            "src/import/pull.c"
-            "src/import/export.c"
-            "src/import/import.c"
-            "src/import/importd.c"
-            # runs `tar` but also creates a temporary directory with the string
-            "src/import/pull-tar.c"
-            # pull-oci.c has tar references handled in postPatch
-            "src/import/pull-oci.c"
-            # tar referenced as file suffix
-            "src/shared/import-util.c"
-          ];
-        }
       ]
       ++ lib.optionals withKmod [
         {
@@ -685,9 +661,6 @@ stdenv.mkDerivation (finalAttrs: {
 
       substituteInPlace src/libsystemd/sd-journal/catalog.c \
         --replace /usr/lib/systemd/catalog/ $out/lib/systemd/catalog/
-
-      substituteInPlace src/import/pull-tar.c src/import/pull-oci.c \
-        --replace 'wait_for_terminate_and_check("tar"' 'wait_for_terminate_and_check("${gnutar}/bin/tar"'
     '';
 
   # These defines are overridden by CFLAGS and would trigger annoying
