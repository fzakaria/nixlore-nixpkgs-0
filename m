From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor-utils: fix aa-remove-unknown
Date: Wed, 15 Jul 2026 18:58:56 +0000
Message-ID: <542328.patch.6bea8bbfd01f@nixpkgs.nixlore.dev>
In-Reply-To: <542328@nixpkgs.nixlore.dev>
References: <542328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542328/commits/6bea8bbfd01f70bb5fc3b2f10948b743242b7c19
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems this was linking against apparmor-parser whilst the file
doesn't actually exist there but rather apparmor-init
---
 pkgs/by-name/ap/apparmor-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index ac360b87646a..3ec57fde8ebe 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -11,7 +11,7 @@
   buildPackages,
 
   # apparmor deps
-  apparmor-parser,
+  apparmor-init,
 }:
 let
   inherit (python3Packages) libapparmor;
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication {
     cd utils
 
     substituteInPlace aa-remove-unknown \
-      --replace-fail "/lib/apparmor/rc.apparmor.functions" "${apparmor-parser}/lib/apparmor/rc.apparmor.functions"
+      --replace-fail "/lib/apparmor/rc.apparmor.functions" "${apparmor-init}/lib/apparmor/rc.apparmor.functions"
     substituteInPlace Makefile \
       --replace-fail "/usr/include/linux/capability.h" "${linuxHeaders}/include/linux/capability.h"
     sed -i -E 's/^(DESTDIR|BINDIR|PYPREFIX)=.*//g' Makefile
