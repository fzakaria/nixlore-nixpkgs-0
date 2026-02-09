From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satisfactorymodmanager: to finalAttrs, remove env.pnpmDeps hack, fetcher 3
Date: Mon, 09 Feb 2026 21:48:08 +0000
Message-ID: <488874.patch.4ba250d5e053@nixpkgs.nixlore.dev>
In-Reply-To: <488874@nixpkgs.nixlore.dev>
References: <488874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488874/commits/4ba250d5e053f88a5b055b68506ca0cd0aff2b52
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sa/satisfactorymodmanager/package.nix     | 34 ++++++++-----------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
index 2823dcd9011d..b5083dbd75b6 100644
--- a/pkgs/by-name/sa/satisfactorymodmanager/package.nix
+++ b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
@@ -19,14 +19,14 @@ let
   wails' = wails.override { nodejs = nodejs_20; };
   pnpm' = pnpm_8.override { nodejs = nodejs_20; };
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "satisfactorymodmanager";
   version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "satisfactorymodding";
     repo = "SatisfactoryModManager";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ndvrgSRblm7pVwnGvxpwtGVMEGp+mqpC4kE87lmt36M=";
   };
 
@@ -56,24 +56,20 @@ buildGoModule rec {
     glib-networking
   ];
 
-  # we use env because buildGoModule doesn't forward all normal attrs
-  # this is pretty hacky
-  env = {
-    pnpmDeps = fetchPnpmDeps {
-      inherit
-        pname
-        version
-        src
-        ;
-      pnpm = pnpm';
-      sourceRoot = "${src.name}/frontend";
-      fetcherVersion = 1;
-      hash = "sha256-OP+3zsNlvqLFwvm2cnBd2bj2Kc3EghQZE3hpotoqqrQ=";
-    };
-
-    pnpmRoot = "frontend";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    pnpm = pnpm';
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    fetcherVersion = 3;
+    hash = "sha256-aicvZ/pmBZNcy/MqH/C12llKnoDm9ahH7egJZh5mIGM=";
   };
 
+  pnpmRoot = "frontend";
+
   # running this caches some additional dependencies for the FOD
   overrideModAttrs = {
     preBuild = ''
@@ -122,4 +118,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
