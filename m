From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] audiobookshelf: rework client build
Date: Sun, 18 Oct 2026 23:16:39 +0000
Message-ID: <575784.patch.0fe67620245e@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/0fe67620245e28b5949a340c32c635fc20d85d0f
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/client.nix  | 16 +++++++++-------
 pkgs/by-name/au/audiobookshelf/package.nix |  5 ++---
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index b7f526624bff..61665f12c575 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -7,17 +7,19 @@
 }:
 buildNpmPackage {
   pname = "audiobookshelf-client";
-  inherit version nodejs;
+  inherit src version nodejs;
 
-  src = "${src}/client";
+  sourceRoot = "${src.name}/client";
 
   npmDepsHash = "sha256-Rvy/bULWyVkGthfpIGkTMO8Lv1miywwea7jLODfm54Y=";
 
-  env = {
-    # don't download the Cypress binary
-    CYPRESS_INSTALL_BINARY = 0;
-    NODE_OPTIONS = "--openssl-legacy-provider";
-  };
+  npmRebuildFlags = [ "--ignore-scripts" ];
 
   npmBuildScript = "generate";
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist "$out"
+    runHook postInstall
+  '';
 }
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 9f8f3716d836..22c2eeec0bf7 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -48,14 +48,12 @@ buildNpmPackage (finalAttrs: {
   dontNpmBuild = true;
   npmInstallFlags = [ "--omit=dev" ];
 
-  client = callPackage ./client.nix { inherit (finalAttrs) src version nodejs; };
-
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/opt/client
     cp -r index.js server package* node_modules $out/opt/
-    cp -r ${finalAttrs.client}/lib/node_modules/audiobookshelf-client/dist $out/opt/client/dist
+    cp -r ${finalAttrs.passthru.client} $out/opt/client/dist
     mkdir $out/bin
 
     echo '${wrapper}' > $out/bin/audiobookshelf
@@ -67,6 +65,7 @@ buildNpmPackage (finalAttrs: {
   '';
 
   passthru = {
+    client = callPackage ./client.nix { inherit (finalAttrs) src version nodejs; };
     tests.basic = nixosTests.audiobookshelf;
     updateScript = nix-update-script { extraArgs = [ "--subpackage=client" ]; };
   };
