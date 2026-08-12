From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnijfilter_4_00: unpin gcc13, pass -std=c90
Date: Wed, 12 Aug 2026 02:15:32 +0000
Message-ID: <551716.patch.771a83d12b39@nixpkgs.nixlore.dev>
In-Reply-To: <551716@nixpkgs.nixlore.dev>
References: <551716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551716/commits/771a83d12b394b92454e179dd71918d041ea0e0b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar to 698f8c73450fa37cbf015d94d2f447b22717e57b and
334ad35f81097d93d51c7cede18446208c8fb4f5, this doesn't inherently need
gcc 13. specifying the standard version is enough, and prevents pulling
in compiler versions that are mostly unused.
---
 pkgs/by-name/cn/cnijfilter_4_00/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cn/cnijfilter_4_00/package.nix b/pkgs/by-name/cn/cnijfilter_4_00/package.nix
index 501892653930..ddd3578bf549 100644
--- a/pkgs/by-name/cn/cnijfilter_4_00/package.nix
+++ b/pkgs/by-name/cn/cnijfilter_4_00/package.nix
@@ -1,5 +1,5 @@
 {
-  gcc13Stdenv,
+  stdenv,
   lib,
   fetchzip,
   autoconf,
@@ -21,7 +21,6 @@
 */
 
 let
-  stdenv = gcc13Stdenv;
   arch =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       "64"
@@ -68,6 +67,8 @@ stdenv.mkDerivation {
     libxml2
   ];
 
+  env.NIX_CFLAGS_COMPILE = " -std=gnu90";
+
   # patches from https://github.com/tokiclover/bar-overlay/tree/master/net-print/cnijfilter
   patches = [
     ./patches/cnijfilter-3.80-1-cups-1.6.patch
