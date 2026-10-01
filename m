From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markitdown-mcp: 0.1.5 -> 0.1.8
Date: Thu, 01 Oct 2026 01:00:47 +0000
Message-ID: <568835.patch.d7e79ad28b54@nixpkgs.nixlore.dev>
In-Reply-To: <568835@nixpkgs.nixlore.dev>
References: <568835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568835/commits/d7e79ad28b547790d805fbf41cf1c944b880beba
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ma/markitdown-mcp/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index 92d6e20473d4..a1dc6eba4b14 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "markitdown-mcp";
-  version = "0.1.5";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "markitdown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqWfft/yaI/0FavhIbAHqltgVfTNk0GJk/phyvdn7Ck=";
+    hash = "sha256-nOzhvIqyq5iV2pKeHqStKELFLRnTRF7+pbxHaV0XZ4s=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/markitdown-mcp";
@@ -23,15 +23,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.hatchling
   ];
 
-  pythonRelaxDeps = [
-    "mcp"
-  ];
-
   dependencies =
     with python3Packages;
     [
       markitdown
-      mcp
+      mcp_2
+      requests
     ]
     ++ markitdown.optional-dependencies.all;
 
