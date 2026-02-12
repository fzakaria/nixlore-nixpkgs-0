From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumi.pkgs.mkPulumiPackage: allow overriding the Python SDK's args
Date: Thu, 12 Feb 2026 16:33:00 +0000
Message-ID: <489840.patch.d696483c8bde@nixpkgs.nixlore.dev>
In-Reply-To: <489840@nixpkgs.nixlore.dev>
References: <489840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489840/commits/d696483c8bde5d43235bfa72c60b0a7598bcd32d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for some “pulumiverse” packages.
---
 .../by-name/pu/pulumi/extra/mk-pulumi-package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
index 643cf73e62e2..eb03f7df1e19 100644
--- a/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
+++ b/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildGoModule,
   fetchFromGitHub,
   python3Packages,
@@ -118,6 +119,7 @@ in
   env ? { },
   meta,
   fetchSubmodules ? false,
+  pythonArgs ? { },
   ...
 }@args:
 let
@@ -175,11 +177,14 @@ mkBasePackage (
       VERSION=v${version} go generate cmd/${cmdRes}/main.go
     '';
 
-    passthru.sdks.python = mkPythonPackage {
-      inherit meta src version;
+    passthru.sdks.python = mkPythonPackage (
+      {
+        inherit meta src version;
 
-      pname = repo;
-    };
+        pname = repo;
+      }
+      // pythonArgs
+    );
   }
-  // args
+  // (lib.removeAttrs args [ "pythonArgs" ])
 )
