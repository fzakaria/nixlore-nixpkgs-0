From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdrant-web-ui: 0.1.40 -> 0.2.15
Date: Tue, 28 Jul 2026 11:12:50 +0000
Message-ID: <546630.patch.c407966f11e7@nixpkgs.nixlore.dev>
In-Reply-To: <546630@nixpkgs.nixlore.dev>
References: <546630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546630/commits/c407966f11e7972fa2fb63d9cd9dc3ae5364bac6
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdrant-web-ui/package.nix | 28 +++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qd/qdrant-web-ui/package.nix b/pkgs/by-name/qd/qdrant-web-ui/package.nix
index 7c6fb3c2dc8f..e7a1a621f049 100644
--- a/pkgs/by-name/qd/qdrant-web-ui/package.nix
+++ b/pkgs/by-name/qd/qdrant-web-ui/package.nix
@@ -1,22 +1,37 @@
 {
   buildNpmPackage,
   fetchFromGitHub,
+  fetchurl,
   lib,
+  nixosTests,
 }:
 buildNpmPackage rec {
   pname = "qdrant-web-ui";
-  version = "0.1.40";
+  version = "0.2.20";
 
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "qdrant-web-ui";
     tag = "v${version}";
-    hash = "sha256-fkgTQZ5172T/reUk9luv9lWON1gkRO6sXPUmfe6f4oc=";
+    hash = "sha256-Z1MCPGM4TFtaydZfyFs2Xr00x3W+kPKKGcuuiqJoF8A=";
   };
 
-  npmDepsHash = "sha256-tET15Dcu8V7ssHgjC09w2zcFSU8Oyb0V+nlpptxmqjo=";
+  # Restore missing lockfile URLs and integrity hashes.
+  # https://github.com/qdrant/qdrant-web-ui/pull/453
+  postPatch = ''
+    cp ${
+      fetchurl {
+        url = "https://raw.githubusercontent.com/qdrant/qdrant-web-ui/8682e0c2bfb21e2470bfa7f37e7611e8e3ea1847/package-lock.json";
+        hash = "sha256-r5kkzFI/PwwRvXlxIUiMSz7rTl9xVWfrxoaiflMQ0go=";
+      }
+    } package-lock.json
+  '';
+
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-mwPwtu05vZHwikiF5fwP9tg5gJfWosThfHm5nLh++ko=";
 
   npmBuildScript = "build-qdrant";
+  npmFlags = [ "--legacy-peer-deps" ];
 
   installPhase = ''
     runHook preInstall
@@ -24,12 +39,17 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
+  passthru.tests = { inherit (nixosTests) qdrant; };
+
   meta = {
     description = "Self-hosted web UI for Qdrant";
     homepage = "https://github.com/qdrant/qdrant-web-ui";
     changelog = "https://github.com/qdrant/qdrant-web-ui/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ xzfc ];
+    maintainers = with lib.maintainers; [
+      xzfc
+      patrickdag
+    ];
     platforms = lib.platforms.all;
   };
 }
