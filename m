From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libselinux: 3.10 -> 3.11
Date: Tue, 22 Sep 2026 11:57:13 +0000
Message-ID: <565823.patch.8721670fc092@nixpkgs.nixlore.dev>
In-Reply-To: <565823@nixpkgs.nixlore.dev>
References: <565823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565823/commits/8721670fc092617f30451296ad9a6aa44db67bc3
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 72d297d4269e..7f0b23d328c7 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -16,7 +16,7 @@ assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.i
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libselinux";
-  version = "3.10";
+  version = "3.11";
   inherit (libsepol) se_url;
 
   outputs = [
@@ -29,16 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "${finalAttrs.se_url}/${finalAttrs.version}/libselinux-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HvIWxbVvt+ClHNKQl4ehdaF+45HgRniUgHhzU56+dms=";
+    hash = "sha256-c9QZxuIOh0rapAGTcsvQl+7PTSduE/J+xeZ9NcC9IDw=";
   };
 
-  patches = [
-    (fetchurl {
-      url = "https://git.yoctoproject.org/meta-selinux/plain/recipes-security/selinux/libselinux/0003-libselinux-restore-drop-the-obsolete-LSF-transitiona.patch?id=62b9c816a5000dc01b28e78213bde26b58cbca9d";
-      hash = "sha256-RiEUibLVzfiRU6N/J187Cs1iPAih87gCZrlyRVI2abU=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     python3
