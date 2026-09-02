From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/93] python3Packages.watergate-local-api: 2025.1.0 -> 2026.2.2
Date: Wed, 02 Sep 2026 20:40:16 +0000
Message-ID: <559280.patch.bfbe474f70fa@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/bfbe474f70fa8ce11f117186db80d4b5e2b258e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/watergate-ai/watergate-local-api-python/compare/2025.1.0...2026.2.2

Changelog: https://github.com/watergate-ai/watergate-local-api-python/releases/tag/2026.2.2
---
 .../python-modules/watergate-local-api/default.nix     | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/watergate-local-api/default.nix b/pkgs/development/python-modules/watergate-local-api/default.nix
index ac7435549ac3..7b84369b611d 100644
--- a/pkgs/development/python-modules/watergate-local-api/default.nix
+++ b/pkgs/development/python-modules/watergate-local-api/default.nix
@@ -7,21 +7,25 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "watergate-local-api";
-  version = "2025.1.0";
+  version = "2026.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "watergate-ai";
     repo = "watergate-local-api-python";
     tag = version;
-    hash = "sha256-px1vtWGW9JlU9ZXvmTq9YXZDmWIU0xYy3KOyamGyY74=";
+    hash = "sha256-0iAxK2l9zNiVTn1FlYSq7EY9Ak2AImeYqtslrfu8qOc=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     aiohttp
