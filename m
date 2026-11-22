From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lvm2: use finalAttrs pattern
Date: Sun, 22 Nov 2026 21:45:58 +0000
Message-ID: <591869.patch.87d6b0dbdc48@nixpkgs.nixlore.dev>
In-Reply-To: <591869@nixpkgs.nixlore.dev>
References: <591869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591869/commits/87d6b0dbdc48aa9f609569ec9f21ba36da96c9f3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lvm2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lv/lvm2/package.nix b/pkgs/by-name/lv/lvm2/package.nix
index 95b3836eb453..3119b243b0b6 100644
--- a/pkgs/by-name/lv/lvm2/package.nix
+++ b/pkgs/by-name/lv/lvm2/package.nix
@@ -34,7 +34,7 @@
 # configure: error: --enable-dmeventd requires --enable-cmdlib to be used as well
 assert enableDmeventd -> enableCmdlib;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname =
     "lvm2"
     + lib.optionalString enableDmeventd "-with-dmeventd"
@@ -45,8 +45,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${version}.tgz"
-      "ftp://sourceware.org/pub/lvm2/LVM2.${version}.tgz"
+      "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${finalAttrs.version}.tgz"
+      "ftp://sourceware.org/pub/lvm2/LVM2.${finalAttrs.version}.tgz"
     ];
     hash = "sha256-1YARuEXfjsE4FsoT6mw51Ms9A4zS19OHrN9Wga19Zjc=";
   };
@@ -233,7 +233,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     changelog = "https://gitlab.com/lvmteam/lvm2/-/blob/v${
-      lib.replaceString "." "_" version
+      lib.replaceString "." "_" finalAttrs.version
     }/WHATS_NEW";
     homepage = "http://sourceware.org/lvm2/";
     description = "Tools to support Logical Volume Management (LVM) on Linux";
@@ -248,4 +248,4 @@ stdenv.mkDerivation rec {
       ajs124
     ];
   };
-}
+})
