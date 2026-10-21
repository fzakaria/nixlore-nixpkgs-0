From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] php86: mark as insecure
Date: Wed, 21 Oct 2026 13:59:58 +0000
Message-ID: <576853.patch.60e2de1de6df@nixpkgs.nixlore.dev>
In-Reply-To: <576853@nixpkgs.nixlore.dev>
References: <576853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576853/commits/60e2de1de6df17621d7de2f5bd9a2c0a39a92c5a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No patches for the RC available.
---
 pkgs/development/interpreters/php/default.nix | 12 +++++++++++-
 pkgs/development/interpreters/php/generic.nix |  2 ++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 223edd87419a..08111c15b8b0 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -13,11 +13,17 @@ let
       version,
       hash ? null,
       phpSrc ? null,
+      knownVulnerabilities ? [ ],
     }:
     let
       base = callPackage ./generic.nix {
         stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
-        inherit version hash phpSrc;
+        inherit
+          version
+          hash
+          phpSrc
+          knownVulnerabilities
+          ;
       };
     in
     base.withExtensions (
@@ -88,5 +94,9 @@ in
       url = "https://downloads.php.net/~svpernova09/php-${version}.tar.xz";
       hash = "sha256-Ex+Hoga92QwXjY5E6AJDrgwzPEzuhTH2PRyqms3YaWo=";
     };
+    knownVulnerabilities = [
+      "CVE-2026-109619"
+      "CVE-2026-109618"
+    ];
   };
 }
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index a1dcce92de39..6f00169e38f4 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -38,6 +38,7 @@ let
       version,
       phpSrc ? null,
       hash ? null,
+      knownVulnerabilities ? [ ],
       extraPatches ? [ ],
       packageOverrides ? (final: prev: { }),
       phpAttrsOverrides ? (final: prev: { }),
@@ -427,6 +428,7 @@ let
 
           meta = {
             description = "HTML-embedded scripting language";
+            inherit knownVulnerabilities;
             homepage = "https://www.php.net/";
             license = lib.licenses.php301;
             mainProgram = "php";
