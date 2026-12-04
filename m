From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpl: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:28:19 +0000
Message-ID: <597412.patch.fbfb30b41c8a@nixpkgs.nixlore.dev>
In-Reply-To: <597412@nixpkgs.nixlore.dev>
References: <597412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597412/commits/fbfb30b41c8abc1a7fe173b3ec64ae29feacbae5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvpl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index d977947a9df3..6043bfabde61 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   replaceVars,
   addDriverRunpath,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,11 +20,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TbneMexrGShBE83WRCHvECucG2/eYMtljwb3yvCTP7k=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
