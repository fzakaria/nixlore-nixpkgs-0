From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] upsies: 2025.04.21 -> 2025.08.23
Date: Sun, 03 Aug 2025 21:04:50 +0000
Message-ID: <430760.patch.81da2f3a0f39@nixpkgs.nixlore.dev>
In-Reply-To: <430760@nixpkgs.nixlore.dev>
References: <430760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430760/commits/81da2f3a0f39eb5c37c87534e893080bff86753a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 9bdea09aefe8..2214733a1f8f 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -18,7 +18,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "upsies";
-  version = "2025.04.21";
+  version = "2025.08.23";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
     owner = "plotski";
     repo = "upsies";
     tag = "v${version}";
-    hash = "sha256-gjv0HOFV1VdfhVejGbV2+bMxP9BPfB3/3p6nOAYMS34=";
+    hash = "sha256-lFK7VBQFILyEf3qlOPYWAQ4XgLFVucY9s8x4unI99K8=";
   };
 
   patches = [
@@ -62,10 +62,15 @@ python3Packages.buildPythonApplication rec {
     unidecode
   ];
 
+  pythonRelaxDeps = [
+    "unidecode"
+  ];
+
   nativeCheckInputs =
     with python3Packages;
     [
       pytest-asyncio
+      pytest-cov-stub
       pytest-mock
       pytest-timeout
       pytest-httpserver
