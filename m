From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] importNpmLock: pass packageSourceOverrides to buildNodeModules
Date: Wed, 29 Oct 2025 03:27:06 +0000
Message-ID: <456663.patch.d4802f3e686a@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663/commits/d4802f3e686aa1cf7f9d9c29e120f7fad2850c64
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/import-npm-lock/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index 90edcc0af60b..ef53d7dcbfda 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -4,6 +4,7 @@
   stdenv,
   callPackages,
   runCommand,
+  linkFarm,
   cctools,
 }:
 
@@ -205,6 +206,7 @@ lib.fix (self: {
       packageLock ? importJSON (npmRoot + "/package-lock.json"),
       nodejs,
       derivationArgs ? { },
+      packageSourceOverrides ? { },
     }:
     stdenv.mkDerivation (
       {
@@ -214,7 +216,12 @@ lib.fix (self: {
         dontUnpack = true;
 
         npmDeps = self.importNpmLock {
-          inherit npmRoot package packageLock;
+          inherit
+            npmRoot
+            package
+            packageLock
+            packageSourceOverrides
+            ;
         };
 
         package = toJSON package;
