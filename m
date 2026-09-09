From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.36pre20260804 -> 2.36pre20260912
Date: Wed, 09 Sep 2026 23:05:00 +0000
Message-ID: <561752.patch.5d781b434fe9@nixpkgs.nixlore.dev>
In-Reply-To: <561752@nixpkgs.nixlore.dev>
References: <561752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561752/commits/5d781b434fe991022dcaacc0499b06a41816cfbf
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix               | 6 +++---
 .../package-management/nix/modular/src/libexpr/package.nix  | 2 ++
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 83280a2a6a4a..d28ebc5e6508 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -208,12 +208,12 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "d8c24e6118d6fb323d4fcd2f311cda9c748452fa";
-            hash = "sha256-SbXYrP5NKa1ySGHvPWE0e39PMOczcyeiXTaxMFsv1vs=";
+            rev = "203f85b2e851fc52e253e8e33eff5fb92936736a";
+            hash = "sha256-ahm58Y+ASv19VGVzC2IwNsQpkVR8rgEwwHDYwnMadkI=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
-          version = "2.36pre20260804_${lib.substring 0 8 src.rev}";
+          version = "2.36pre20260912_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
index 2af58b0a241c..e254548194c7 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
@@ -14,6 +14,7 @@
   boehmgc,
   libcpuid,
   nlohmann_json,
+  sqlite,
   toml11,
 
   # Configuration Options
@@ -51,6 +52,7 @@ mkMesonLibrary (finalAttrs: {
   buildInputs = [
     toml11
   ]
+  ++ lib.optional (lib.versionAtLeast version "2.36pre") sqlite
   ++ lib.optional ((lib.versionAtLeast version "2.35pre") && stdenv.hostPlatform.isx86_64) libcpuid;
 
   propagatedBuildInputs = [
