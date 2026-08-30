From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] mask: include Swift support
Date: Sun, 30 Aug 2026 03:43:41 +0000
Message-ID: <557896.patch.c82350cedd10@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/c82350cedd10dc38863478fd7f22360405cdc9e1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mask/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mask/package.nix b/pkgs/by-name/ma/mask/package.nix
index 6cd1458177c1..f3c9c26e77b9 100644
--- a/pkgs/by-name/ma/mask/package.nix
+++ b/pkgs/by-name/ma/mask/package.nix
@@ -12,6 +12,7 @@
   php,
   python3,
   ruby,
+  swift,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,11 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     php
     python3
     ruby
-  ];
-
-  checkFlags = [
-    # requires swift which currently fails to build
-    "--skip=swift"
+    swift
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
