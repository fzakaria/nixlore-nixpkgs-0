From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp-slim: use mcp_1
Date: Wed, 21 Oct 2026 23:28:44 +0000
Message-ID: <577109.patch.9e5e7860b248@nixpkgs.nixlore.dev>
In-Reply-To: <577109@nixpkgs.nixlore.dev>
References: <577109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577109/commits/9e5e7860b248bc7646e5a4a0c1b6747a5ad40ffe
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp-slim/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index c58b8f66d55c..ce53e57a9eb5 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -20,7 +20,7 @@
   httpx,
   jsonref,
   jsonschema-path,
-  mcp,
+  mcp_1,
   openai,
   openapi-pydantic,
   opentelemetry-api,
@@ -45,7 +45,9 @@
 
   # tests
   anyio,
-}:
+}: let
+  mcp = mcp_1;
+in
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp-slim";
