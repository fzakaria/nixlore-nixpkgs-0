From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zynaddsubfx.mruby-zest: build with gcc14 to fix unresponsive ui
Date: Thu, 12 Mar 2026 00:27:48 +0000
Message-ID: <499096.patch.b743b5a348bb@nixpkgs.nixlore.dev>
In-Reply-To: <499096@nixpkgs.nixlore.dev>
References: <499096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499096/commits/b743b5a348bbb659bebfbc294edc76430c147ad8
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix b/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix
index 2ac6578b2b66..5a86f6e88d2c 100644
--- a/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix
+++ b/pkgs/by-name/zy/zynaddsubfx/mruby-zest/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gcc14Stdenv,
   fetchFromGitHub,
   bison,
   pkg-config,
@@ -11,7 +11,10 @@
   libx11,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+# UI becomes unresponsive when built with GCC 15
+# (building with -std=gnu17 does not fix the issue)
+# https://github.com/mruby-zest/mruby-zest-build/issues/127
+gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "mruby-zest";
   version = "3.0.6";
 
