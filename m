From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.37pre20261119_3705f35d -> 2.37pre20261124_e7386085
Date: Tue, 24 Nov 2026 12:52:54 +0000
Message-ID: <592556.patch.dfd52640f0b8@nixpkgs.nixlore.dev>
In-Reply-To: <592556@nixpkgs.nixlore.dev>
References: <592556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592556/commits/dfd52640f0b8bf7ad40ed5f2eb230926d355a8b4
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix               | 6 +++---
 .../package-management/nix/modular/src/libexpr/package.nix  | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e9c8b93f1107..00e02b615345 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -226,12 +226,12 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "3705f35ddcdca8d777c1d75b939eb6a3a4ac9ebb";
-            hash = "sha256-iAMmddn8BngOfPG7sc59wDJDsmUL1cKEL43mU1rDHY4=";
+            rev = "e7386085ec51667d4b1d2b130f3a07ca93f50edc";
+            hash = "sha256-uD5rnTrWA0BFQffenPCIQrlZAxAMM2l9vgzk8rrSDxc=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
-          version = "2.37pre20261119_${lib.substring 0 8 src.rev}";
+          version = "2.37pre20261124_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
index e254548194c7..f72b049ab62e 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
@@ -5,6 +5,7 @@
 
   bison,
   flex,
+  re2c,
   cmake, # for resolving toml11 dep
 
   nix-util,
@@ -45,7 +46,7 @@ mkMesonLibrary (finalAttrs: {
 
   nativeBuildInputs = [
     bison
-    flex
+    (if lib.versionAtLeast version "2.37pre" then re2c else flex)
     cmake
   ];
 
