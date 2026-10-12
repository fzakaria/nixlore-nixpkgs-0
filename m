From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] thrift: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:33 +0000
Message-ID: <573073.patch.f717514d03df@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/f717514d03df8028fc4f3a14cb7bc19b467704e1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 14bd0ed0f1ed..7c415fb9e22a 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -12,7 +12,6 @@
   bison,
   flex,
   ctestCheckHook,
-  buildPackages,
   static ? stdenv.hostPlatform.isStatic,
 }:
 
@@ -42,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     flex
     pkg-config
-    (buildPackages.python3.withPackages (
+    (python3.withPackages (
       ps:
       with ps;
       [
