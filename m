From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uif2iso: fix build with gcc15, fix version
Date: Wed, 22 Apr 2026 22:37:14 +0000
Message-ID: <512570.patch.2d351f7b2c4e@nixpkgs.nixlore.dev>
In-Reply-To: <512570@nixpkgs.nixlore.dev>
References: <512570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512570/commits/2d351f7b2c4eae14c1b4408af008fd8300e43475
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uif2iso/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ui/uif2iso/package.nix b/pkgs/by-name/ui/uif2iso/package.nix
index 95fc5781b3bd..fd58c3c0a4b5 100644
--- a/pkgs/by-name/ui/uif2iso/package.nix
+++ b/pkgs/by-name/ui/uif2iso/package.nix
@@ -2,19 +2,30 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   unzip,
   zlib,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation {
   pname = "uif2iso";
-  version = "0.1.7";
+  version = "0.1.7c";
 
   src = fetchurl {
     url = "https://aluigi.altervista.org/mytoolz/uif2iso.zip";
     sha256 = "1v18fmlzhkkhv8xdc9dyvl8vamwg3ka4dsrg7vvmk1f2iczdx3dp";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/app-cdr/uif2iso/files/uif2iso-0.1.7c-fix_c23.patch?id=80ed6e7c6b7b628e80f9f76d614c49f583ed5152";
+      hash = "sha256-8b18Q6gGVd2pjQzRf17jhrYuaz86crHH26gOJy/krqk=";
+      stripLen = 2;
+      extraPrefix = "";
+    })
+  ];
+
   nativeBuildInputs = [ unzip ];
   buildInputs = [ zlib ];
 
@@ -22,6 +33,9 @@ stdenv.mkDerivation {
     make -C . prefix="$out" install;
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Tool for converting single/multi part UIF image files to ISO";
     homepage = "http://aluigi.org/mytoolz.htm#uif2iso";
