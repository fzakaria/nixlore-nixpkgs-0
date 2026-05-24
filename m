From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/85] nexa: fix aarch64-linux builld
Date: Sun, 24 May 2026 16:40:51 +0000
Message-ID: <523674.patch.5f15ac37d385@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/5f15ac37d385f12b5740fac8d211a271a816e7de
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexa/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ne/nexa/package.nix b/pkgs/by-name/ne/nexa/package.nix
index d18777cfcb1b..e2e15eaddb99 100644
--- a/pkgs/by-name/ne/nexa/package.nix
+++ b/pkgs/by-name/ne/nexa/package.nix
@@ -25,6 +25,8 @@
   lame,
   mpg123,
   llvmPackages,
+  pcaudiolib,
+  sonic,
 }:
 
 let
@@ -79,6 +81,9 @@ buildGo125Module (finalAttrs: {
       zlib
       pcre2
       gfortran.cc.lib
+      openssl
+      pcaudiolib
+      sonic
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (darwinMinVersionHook "12.0")
@@ -123,6 +128,7 @@ buildGo125Module (finalAttrs: {
   '';
 
   env.CGO_ENABLED = "1";
+  env.CGO_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-lssl -lcrypto";
 
   ldflags = [
     "-s"
