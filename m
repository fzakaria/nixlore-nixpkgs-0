From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] _0xffff: fix cross compile
Date: Fri, 11 Sep 2026 18:46:33 +0000
Message-ID: <562365.patch.3ecca3bbe8f5@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/3ecca3bbe8f5f062cf1e51973f1e858bc7c06dbd
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/_0/_0xffff/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/_0/_0xffff/package.nix b/pkgs/by-name/_0/_0xffff/package.nix
index b30e4a273375..ad999a461a71 100644
--- a/pkgs/by-name/_0/_0xffff/package.nix
+++ b/pkgs/by-name/_0/_0xffff/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   libusb-compat-0_1,
   versionCheckHook,
@@ -19,8 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   buildInputs = [ libusb-compat-0_1 ];
 
+  makeFlags = [
+    "CC=cc"
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ];
+
   installFlags = [
     "DESTDIR=$(out)"
     "PREFIX="
