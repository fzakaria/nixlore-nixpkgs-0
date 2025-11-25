From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] skawarePackages.buildPackage: propagate buildInputs / nativeBuildInputs
Date: Tue, 25 Nov 2025 21:24:24 +0000
Message-ID: <465064.patch.a13a062dc0c2@nixpkgs.nixlore.dev>
In-Reply-To: <465064@nixpkgs.nixlore.dev>
References: <465064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465064/commits/a13a062dc0c2fde600daebcf6407e7ace2c97c90
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/build-skaware-package.nix         | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 063a1d9461b2..07f9ff8ef42a 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -40,6 +40,9 @@
   passthru ? { },
   # : attributes to be merged into meta
   broken ? false,
+  nativeBuildInputs ? [ ],
+  buildInputs ? [ ],
+  propagatedBuildInputs ? [ ],
 }:
 
 let
@@ -115,7 +118,12 @@ stdenv.mkDerivation {
     # http://www.skarnet.org/cgi-bin/archive.cgi?1:mss:623:heiodchokfjdkonfhdph
     ++ (lib.optional stdenv.hostPlatform.isDarwin "--build=${stdenv.hostPlatform.system}");
 
-  inherit postConfigure;
+  inherit
+    postConfigure
+    nativeBuildInputs
+    buildInputs
+    propagatedBuildInputs
+    ;
 
   makeFlags = lib.optionals stdenv.cc.isClang [
     "AR=${stdenv.cc.targetPrefix}ar"
