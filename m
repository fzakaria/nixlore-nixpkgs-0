From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resholve: adapt to marking of py2 setuptools CVE
Date: Thu, 30 Apr 2026 01:42:50 +0000
Message-ID: <514919.patch.3580fa1a7960@nixpkgs.nixlore.dev>
In-Reply-To: <514919@nixpkgs.nixlore.dev>
References: <514919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514919/commits/3580fa1a7960a7086363b305a1127167a9c47ecd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index d04350f44364..9f4f1bc85715 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -33,6 +33,9 @@ let
     stripIdlelib = true;
     stripTests = true;
     enableOptimizations = false;
+    packageOverrides = prev: final: {
+      setuptools = removeKnownVulnerabilities final.setuptools;
+    };
   };
   callPackage = lib.callPackageWith (pkgsBuildHost // { python27 = python27'; });
   source = callPackage ./source.nix { };
