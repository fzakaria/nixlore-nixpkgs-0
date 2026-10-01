From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean-lsp-mcp: 0.28.1 -> 0.31.0
Date: Thu, 01 Oct 2026 01:00:45 +0000
Message-ID: <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
In-Reply-To: <568834@nixpkgs.nixlore.dev>
References: <568834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568834/commits/29bc96b1dbcb71ee0c2ad9be64301a06d7985a42
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
index 442a029b2495..85157e653529 100644
--- a/pkgs/by-name/le/lean-lsp-mcp/package.nix
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lean-lsp-mcp";
-  version = "0.28.1";
+  version = "0.31.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,21 +15,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "oOo0oOo";
     repo = "lean-lsp-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dpVWJ598in9S/GlYrnqZgz2T/5vQV1m/eI+lQBiD8w4=";
+    hash = "sha256-LUjOgJTGFRcthGjBM3wyeSNAsqziGxTSDA9X1Fjpg8c=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
     leanclient
-    mcp
+    mcp_2
     orjson
     certifi
   ];
 
   pythonRelaxDeps = [
-    "mcp"
+    "certifi"
     "leanclient"
+    "mcp"
   ];
 
   # Tests require a real Lean toolchain
