From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lean-lsp-mcp: drop the leanclient dependency relaxation
Date: Thu, 10 Sep 2026 19:42:03 +0000
Message-ID: <561984.patch.861a8960afcc@nixpkgs.nixlore.dev>
In-Reply-To: <561984@nixpkgs.nixlore.dev>
References: <561984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561984/commits/861a8960afcce8aaf6109fbbba0f960618996bc0
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declares leanclient>=0.12.1, which the tree now satisfies. The
mcp relaxation stays: upstream pins mcp[cli]==1.28.1 exactly.
---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
index 442a029b2495..01cbb1fd21af 100644
--- a/pkgs/by-name/le/lean-lsp-mcp/package.nix
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -27,10 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     certifi
   ];
 
-  pythonRelaxDeps = [
-    "mcp"
-    "leanclient"
-  ];
+  pythonRelaxDeps = [ "mcp" ];
 
   # Tests require a real Lean toolchain
   doCheck = false;
