From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] libossp_uuid: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:50 +0000
Message-ID: <598343.patch.ed3f160118a2@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/ed3f160118a210d9eeb247eaa675c58b8832f47c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libossp_uuid/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libossp_uuid/package.nix b/pkgs/by-name/li/libossp_uuid/package.nix
index 3d2af7875c5b..24d23d4da70b 100644
--- a/pkgs/by-name/li/libossp_uuid/package.nix
+++ b/pkgs/by-name/li/libossp_uuid/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "11a615225baa5f8bb686824423f50e4427acd3f70d394765bdff32801f0fd5b0";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   configureFlags = [
     "ac_cv_va_copy=C99"
   ]
@@ -20,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./shtool.patch ];
 
+  # uuid-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/uuid-config
+  '';
+
   meta = {
     homepage = "http://www.ossp.org/pkg/lib/uuid/";
     description = "OSSP uuid ISO-C and C++ shared library";
