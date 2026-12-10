From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.awscrt: depends on openssl
Date: Thu, 10 Dec 2026 05:25:46 +0000
Message-ID: <600168.patch.2edbea6b8c26@nixpkgs.nixlore.dev>
In-Reply-To: <600168@nixpkgs.nixlore.dev>
References: <600168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600168/commits/2edbea6b8c266daa4a4e12705acf302a58ae85db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build fails with

    /nix/store/zmgigwj6svrmkhjf5xz91ggrz2dc5f34-binutils-2.46.1/bin/ld.bfd: cannot find -lcrypto: No such file or directory

Note that using aws-lc results in the same error.
---
 pkgs/development/python-modules/awscrt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
index c7fa3e5abce6..2d28b1eea1c5 100644
--- a/pkgs/development/python-modules/awscrt/default.nix
+++ b/pkgs/development/python-modules/awscrt/default.nix
@@ -13,6 +13,7 @@
   aws-c-mqtt,
   aws-c-s3,
   aws-checksums,
+  openssl,
   s2n-tls,
 }:
 
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
     aws-c-mqtt
     aws-c-s3
     aws-checksums
+    openssl
     s2n-tls
   ];
 
