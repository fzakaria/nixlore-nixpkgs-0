From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python3Packages.googleapis-common-protos: 1.70.0 -> 3.31.3"
Date: Sun, 08 Mar 2026 16:22:02 +0000
Message-ID: <497944.patch.8ada3378a5a9@nixpkgs.nixlore.dev>
In-Reply-To: <497944@nixpkgs.nixlore.dev>
References: <497944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497944/commits/8ada3378a5a9250288245eee86dc67bd020b9d11
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8509e9927a04bc6159a45dd1653ca5f790780d32 because it
picked a tag from a different project.
---
 .../python-modules/googleapis-common-protos/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/googleapis-common-protos/default.nix b/pkgs/development/python-modules/googleapis-common-protos/default.nix
index 0c065525c0ce..5195d3472c5f 100644
--- a/pkgs/development/python-modules/googleapis-common-protos/default.nix
+++ b/pkgs/development/python-modules/googleapis-common-protos/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "googleapis-common-protos";
-  version = "3.31.3";
+  version = "1.70.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    tag = "google-cloud-build-v${version}";
-    hash = "sha256-qQ+8X6I8lt4OTgbvODsbdab2dYUk0wxWsbaVT2T651U=";
+    rev = "googleapis-common-protos-v${version}";
+    hash = "sha256-E1LISOLQcXqUMTTPLR+lwkR6gF1fuGGB44j38cIK/Z4=";
   };
 
   sourceRoot = "${src.name}/packages/googleapis-common-protos";
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   meta = {
     description = "Common protobufs used in Google APIs";
     homepage = "https://github.com/googleapis/python-api-common-protos";
-    changelog = "https://github.com/googleapis/python-api-common-protos/releases/tag/${src.tag}";
+    changelog = "https://github.com/googleapis/python-api-common-protos/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
