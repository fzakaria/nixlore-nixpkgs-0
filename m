From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-geo-type: 3.31.3 -> 0.7.0
Date: Wed, 01 Jul 2026 02:10:29 +0000
Message-ID: <537264.patch.19da2a02f17a@nixpkgs.nixlore.dev>
In-Reply-To: <537264@nixpkgs.nixlore.dev>
References: <537264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537264/commits/19da2a02f17a7443a52177afe562e5e2729b4b8e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/google-geo-type-v3.31.3...google-geo-type-v0.7.0

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-geo-type-v0.7.0/packages/google-geo-type/CHANGELOG.md
---
 .../python-modules/google-geo-type/default.nix        | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-geo-type/default.nix b/pkgs/development/python-modules/google-geo-type/default.nix
index 59343625e0d4..d7d9b5d5f3e7 100644
--- a/pkgs/development/python-modules/google-geo-type/default.nix
+++ b/pkgs/development/python-modules/google-geo-type/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "google-geo-type";
-  version = "3.31.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    tag = "google-cloud-build-v${version}";
-    hash = "sha256-qQ+8X6I8lt4OTgbvODsbdab2dYUk0wxWsbaVT2T651U=";
+    tag = "google-geo-type-v${version}";
+    hash = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
   };
 
   sourceRoot = "${src.name}/packages/google-geo-type";
@@ -45,7 +45,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "google-geo-type-v"; };
+  passthru = {
+    skipBulkUpdate = true; # chooses tag for a different project
+    updateScript = gitUpdater { rev-prefix = "google-geo-type-v"; };
+  };
 
   meta = {
     changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-geo-type/CHANGELOG.md";
