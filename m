From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm-oracle_25: set as default for graalvm-oracle
Date: Tue, 16 Sep 2025 15:53:06 +0000
Message-ID: <443476.patch.e88bed7fa1f0@nixpkgs.nixlore.dev>
In-Reply-To: <443476@nixpkgs.nixlore.dev>
References: <443476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443476/commits/e88bed7fa1f02206ffec1309480a1b29cc854341
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes graalvm-oracle_25 the default for graalvm-oracle.
---
 pkgs/development/compilers/graalvm/default.nix                | 2 +-
 pkgs/development/compilers/graalvm/graalvm-oracle/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 53323688c3a3..1259ed21e679 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -30,7 +30,7 @@ lib.makeScope pkgs.newScope (
       autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1.18.0" ];
     });
     graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
-    graalvm-oracle = self.graalvm-oracle_24;
+    graalvm-oracle = self.graalvm-oracle_25;
   }
   // lib.optionalAttrs config.allowAliases {
     graalvm-oracle_22 = throw "GraalVM 22 is EOL, use a newer version instead";
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index d700c8cb78e5..22d13019119d 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   graalvmPackages,
   useMusl ? false,
-  version ? "24",
+  version ? "25",
 }:
 
 graalvmPackages.buildGraalvm {
