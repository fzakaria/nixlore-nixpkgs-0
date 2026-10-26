From: "Taylor Fausak" <taylor@fausak.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hooky: build with justStaticExecutables
Date: Mon, 26 Oct 2026 15:21:17 +0000
Message-ID: <579270.patch.61a78893bf82@nixpkgs.nixlore.dev>
In-Reply-To: <579270@nixpkgs.nixlore.dev>
References: <579270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579270/commits/61a78893bf824d7bf19f5fe6ba5e68f604154fc6
X-GitHub-Login: tfausak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/ho/hooky/package.nix | 121 ++++++++++++++++--------------
 1 file changed, 63 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 9165d1bdf7c7..295024e6b38f 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -9,64 +9,69 @@ let
   haskellPackages = haskell.packages.ghc912;
 in
 
-haskellPackages.mkDerivation {
-  pname = "hooky";
-  version = "1.0.7";
+haskell.lib.compose.justStaticExecutables (
+  haskellPackages.callPackage (
+    { mkDerivation }:
+    mkDerivation {
+      pname = "hooky";
+      version = "1.0.7";
 
-  src = fetchFromGitHub {
-    owner = "brandonchinn178";
-    repo = "hooky";
-    rev = "24359d44a05b9c0f3615f40b13456157112de33c";
-    hash = "sha256-zPS0z3tyxCm4vlXNrkScysfyMaj67RaKhoi7x00uGis=";
-  };
+      src = fetchFromGitHub {
+        owner = "brandonchinn178";
+        repo = "hooky";
+        rev = "24359d44a05b9c0f3615f40b13456157112de33c";
+        hash = "sha256-zPS0z3tyxCm4vlXNrkScysfyMaj67RaKhoi7x00uGis=";
+      };
 
-  isLibrary = true;
-  isExecutable = true;
-  libraryHaskellDepends = with haskellPackages; [
-    base
-    ansi-terminal
-    bytestring
-    concurrent-output
-    containers
-    deepseq
-    directory
-    file-io
-    filepath
-    Glob
-    kdl-hs
-    os-string
-    process
-    scientific
-    text
-    time
-    unliftio
-  ];
-  executableHaskellDepends = with haskellPackages; [
-    base
-    containers
-    directory
-    file-io
-    filepath
-    optparse-applicative
-    process
-    text
-    unliftio
-  ];
-  testHaskellDepends = with haskellPackages; [
-    base
-    directory
-    filepath
-    process
-    skeletest
-    temporary
-    text
-    unliftio
-  ];
-  doCheck = false;
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = with haskellPackages; [
+        base
+        ansi-terminal
+        bytestring
+        concurrent-output
+        containers
+        deepseq
+        directory
+        file-io
+        filepath
+        Glob
+        kdl-hs
+        os-string
+        process
+        scientific
+        text
+        time
+        unliftio
+      ];
+      executableHaskellDepends = with haskellPackages; [
+        base
+        containers
+        directory
+        file-io
+        filepath
+        optparse-applicative
+        process
+        text
+        unliftio
+      ];
+      testHaskellDepends = with haskellPackages; [
+        base
+        directory
+        filepath
+        process
+        skeletest
+        temporary
+        text
+        unliftio
+      ];
+      doCheck = false;
 
-  homepage = "https://github.com/brandonchinn178/hooky";
-  description = "A minimal git hooks manager.";
-  maintainers = with lib.maintainers; [ brandonchinn178 ];
-  license = lib.licenses.bsd3;
-  mainProgram = "hooky";
-}
+      homepage = "https://github.com/brandonchinn178/hooky";
+      description = "A minimal git hooks manager.";
+      maintainers = with lib.maintainers; [ brandonchinn178 ];
+      license = lib.licenses.bsd3;
+      mainProgram = "hooky";
+    }
+  ) { }
+)
