From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resholve: override pip's knownVulnerabilities
Date: Thu, 30 Apr 2026 01:49:53 +0000
Message-ID: <514922.patch.e4f7a5a43014@nixpkgs.nixlore.dev>
In-Reply-To: <514922@nixpkgs.nixlore.dev>
References: <514922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514922/commits/e4f7a5a4301480a4fc6b40eea71e9150bb9953cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index 9f4f1bc85715..a8061d19fe0d 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -33,8 +33,9 @@ let
     stripIdlelib = true;
     stripTests = true;
     enableOptimizations = false;
-    packageOverrides = prev: final: {
-      setuptools = removeKnownVulnerabilities final.setuptools;
+    packageOverrides = final: prev: {
+      pip = removeKnownVulnerabilities prev.pip;
+      setuptools = removeKnownVulnerabilities prev.setuptools;
     };
   };
   callPackage = lib.callPackageWith (pkgsBuildHost // { python27 = python27'; });
