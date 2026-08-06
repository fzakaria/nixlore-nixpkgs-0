From: =?utf-8?q?J=C3=A9r=C3=A9my_Audiger?= <jeremy.audiger@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.agent-client-protocol: 0.11.1 -> 0.12.0
Date: Thu, 06 Aug 2026 18:10:22 +0000
Message-ID: <549949.patch.6ec18626202a@nixpkgs.nixlore.dev>
In-Reply-To: <549949@nixpkgs.nixlore.dev>
References: <549949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549949/commits/6ec18626202a857a62358e81d6ee23d243cb054c
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jérémy Audiger <jeremy.audiger@icloud.com>
---
 .../python-modules/agent-client-protocol/default.nix     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index a1cdec94b3c3..36c8d4a1d56c 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "0.11.1";
+  version = "0.12.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "agentclientprotocol";
     repo = "python-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-R4DYTUuy7vs4c+8k4nF7IjOWVjICGe/Zf9/QlyXu94U=";
+    hash = "sha256-IJJ4zgwkLP7CnU330X1K6p/We3A+tm/Veu64C2XhPS8=";
   };
 
   build-system = [
@@ -57,6 +57,11 @@ buildPythonPackage (finalAttrs: {
     "test_spawn_agent_process_roundtrip"
   ];
 
+  disabledTestPaths = [
+    # Optional HTTP transport dependencies are not packaged here.
+    "tests/http"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
