From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] audiobookshelf: add routerBasePath input
Date: Sun, 18 Oct 2026 23:16:42 +0000
Message-ID: <575784.patch.bdaace8c1cf5@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/bdaace8c1cf5f3b9deaa1c226490edbd68c74da4
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/client.nix  | 3 +++
 pkgs/by-name/au/audiobookshelf/package.nix | 9 ++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
index 61665f12c575..a72cc50e62bc 100644
--- a/pkgs/by-name/au/audiobookshelf/client.nix
+++ b/pkgs/by-name/au/audiobookshelf/client.nix
@@ -1,6 +1,7 @@
 {
   src,
   version,
+  routerBasePath,
 
   buildNpmPackage,
   nodejs,
@@ -13,6 +14,8 @@ buildNpmPackage {
 
   npmDepsHash = "sha256-Rvy/bULWyVkGthfpIGkTMO8Lv1miywwea7jLODfm54Y=";
 
+  env.ROUTER_BASE_PATH = routerBasePath;
+
   npmRebuildFlags = [ "--ignore-scripts" ];
 
   npmBuildScript = "generate";
diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 858c5514b0ab..137ff2ca834b 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -12,6 +12,7 @@
   jq,
   nixosTests,
   nix-update-script,
+  routerBasePath ? "/audiobookshelf",
 }:
 
 let
@@ -56,6 +57,9 @@ buildNpmPackage (finalAttrs: {
     "NUSQLITE3_PATH"
     "${nunicode.sqlite}/lib/libnusqlite3"
     "--set"
+    "ROUTER_BASE_PATH"
+    (lib.escapeShellArg routerBasePath)
+    "--set"
     "SKIP_BINARIES_CHECK"
     "1"
     "--set"
@@ -79,7 +83,10 @@ buildNpmPackage (finalAttrs: {
   '';
 
   passthru = {
-    client = callPackage ./client.nix { inherit (finalAttrs) src version nodejs; };
+    client = callPackage ./client.nix {
+      inherit (finalAttrs) src version nodejs;
+      inherit routerBasePath;
+    };
     tests.basic = nixosTests.audiobookshelf;
     updateScript = nix-update-script { extraArgs = [ "--subpackage=client" ]; };
   };
