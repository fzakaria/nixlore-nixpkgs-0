From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefilesync: 14.3 -> 14.4
Date: Tue, 29 Jul 2025 21:04:59 +0000
Message-ID: <429460.patch.47bff47c4ee2@nixpkgs.nixlore.dev>
In-Reply-To: <429460@nixpkgs.nixlore.dev>
References: <429460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429460/commits/47bff47c4ee2a65eb0fe64525dcd371219c693d1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index cae6b454a237..c71d6aae4146 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freefilesync";
-  version = "14.3";
+  version = "14.4";
 
   src = fetchurl {
     url = "https://freefilesync.org/download/FreeFileSync_${finalAttrs.version}_Source.zip";
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       rm -f $out
       tryDownload "$url"
     '';
-    hash = "sha256-F8oIoG+SaHwhT7aA+iYp9/eWyGf6CiDIGm6Y2px0wlI=";
+    hash = "sha256-Jx/Q/RsCTy06kJfJeatqrEoTMz7wLZvPQ3bzFClvKWc=";
   };
 
   sourceRoot = ".";
@@ -73,12 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # https://freefilesync.org/forum/viewtopic.php?t=12163
-  postPatch = ''
-    substituteInPlace zen/socket.h zen/sys_error.h \
-      --replace-fail "#undef G_GNUC_UNUSED" ""
-  '';
-
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
