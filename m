From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/40] python3Packages.openai-agents: fix dependencies, relax openai dependency
Date: Thu, 17 Sep 2026 21:42:43 +0000
Message-ID: <564353.patch.b745875580cb@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/b745875580cbd229360ec88e3eb946f25955e3f2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/openai-agents/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 70b3155e7003..b4e1acbf7007 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -8,14 +8,15 @@
   openai,
   pydantic,
   requests,
-  types-requests,
   typing-extensions,
+  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "openai-agents";
   version = "0.18.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
@@ -27,14 +28,18 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "openai"
+  ];
+
   dependencies = [
     griffelib
     mcp
     openai
     pydantic
     requests
-    types-requests
     typing-extensions
+    websockets
   ];
 
   pythonImportsCheck = [
