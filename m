From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebrowser: 2.40.1 -> 2.42.5, add update script
Date: Sat, 16 Aug 2025 12:20:37 +0000
Message-ID: <434216.patch.7fd23d75942d@nixpkgs.nixlore.dev>
In-Reply-To: <434216@nixpkgs.nixlore.dev>
References: <434216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434216/commits/7fd23d75942dc3944767bd90f2289c6fde5edbc2
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch from mkderivation to buildNpmPackage for update-script
- switch to buildGoModule as 'Newer toolchain versions should build projects developed against older toolchains without problems.'
- add update-script for ryantm updates as this project is now active and publishing new builds every week.

Signed-off-by: Hritwik <hritwiksinghal@protonmail.com>
---
 pkgs/by-name/fi/filebrowser/package.nix | 44 ++++++++++++-------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 47524bc3b457..6322707f1ef9 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -1,64 +1,61 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
-  buildGo123Module,
-  nodejs_22,
+  buildGoModule,
+  buildNpmPackage,
   pnpm_9,
-
+  nix-update-script,
   nixosTests,
 }:
 
 let
-  version = "2.40.1";
+  version = "2.42.5";
 
   pnpm = pnpm_9;
-  nodejs = nodejs_22;
 
   src = fetchFromGitHub {
     owner = "filebrowser";
     repo = "filebrowser";
     rev = "v${version}";
-    hash = "sha256-UsY5pJU0eVeYQVi7Wqf4RrBfPLQv78zHi96mTLJJS1o=";
+    hash = "sha256-6AZwWdYQlaQ30Q5ohi9ovlUJZZ+u7Wqc5mfRW/3t7Zs=";
   };
 
-  frontend = stdenv.mkDerivation (finalAttrs: {
+  frontend = buildNpmPackage rec {
     pname = "filebrowser-frontend";
     inherit version src;
 
-    nativeBuildInputs = [
-      nodejs
-      pnpm.configHook
-    ];
+    sourceRoot = "${src.name}/frontend";
 
-    pnpmRoot = "frontend";
+    npmConfigHook = pnpm.configHook;
+    npmDeps = pnpmDeps;
 
     pnpmDeps = pnpm.fetchDeps {
-      inherit (finalAttrs) pname version src;
+      inherit
+        pname
+        version
+        src
+        sourceRoot
+        ;
       fetcherVersion = 2;
-      sourceRoot = "${src.name}/frontend";
-      hash = "sha256-AwjMQ9LDJ72x5JYdtLF4V3nxJTYiCb8e/RVyK3IwPY4=";
+      hash = "sha256-uGEw6Wt6hXEcYQzXYzfgo3fcCX7Hj39bLHsT1rsGy74=";
     };
 
     installPhase = ''
       runHook preInstall
 
-      pnpm install -C frontend --frozen-lockfile
-      pnpm run -C frontend build
-
       mkdir $out
-      mv frontend/dist $out
+      mv dist $out
 
       runHook postInstall
     '';
-  });
+  };
 
 in
-buildGo123Module {
+buildGoModule {
   pname = "filebrowser";
   inherit version src;
 
-  vendorHash = "sha256-FY5rPzWAzkrDaFktTM7VxO/hMk17/x21PL1sKq0zlxg=";
+  vendorHash = "sha256-aVtL64Cm+nqum/qHFvplpEawgMXM2S6l8QFrJBzLVtU=";
 
   excludedPackages = [ "tools" ];
 
@@ -71,6 +68,7 @@ buildGo123Module {
   ];
 
   passthru = {
+    updateScript = nix-update-script { };
     inherit frontend;
     tests = {
       inherit (nixosTests) filebrowser;
