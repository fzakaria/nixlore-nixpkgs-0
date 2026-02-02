From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystalline: fix build
Date: Mon, 02 Feb 2026 10:33:15 +0000
Message-ID: <486227.patch.ab8325737a7d@nixpkgs.nixlore.dev>
In-Reply-To: <486227@nixpkgs.nixlore.dev>
References: <486227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486227/commits/ab8325737a7d11aa8fba315c66a17a4f3881a35f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/crystalline/default.nix         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
index ee347a86788c..b9e36fb47a46 100644
--- a/pkgs/development/tools/language-servers/crystalline/default.nix
+++ b/pkgs/development/tools/language-servers/crystalline/default.nix
@@ -29,6 +29,7 @@ crystal.buildCrystalPackage {
     openssl
     makeWrapper
   ];
+  env.LLVM_CONFIG = lib.getExe' (lib.getDev llvmPackages.llvm) "llvm-config";
 
   doCheck = false;
   doInstallCheck = false;
@@ -44,7 +45,11 @@ crystal.buildCrystalPackage {
   };
 
   postInstall = ''
-    wrapProgram "$out/bin/crystalline" --prefix PATH : '${lib.makeBinPath [ llvmPackages.llvm.dev ]}'
+    wrapProgram "$out/bin/crystalline" --prefix PATH : '${
+      lib.makeBinPath [
+        (lib.getDev llvmPackages.llvm)
+      ]
+    }'
   '';
 
   meta = {
