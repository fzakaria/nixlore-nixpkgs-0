From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.agent-client-protocol: 0.12.1 -> 1.0.0
Date: Wed, 09 Dec 2026 21:00:53 +0000
Message-ID: <600018.patch.1d46b4ef6f65@nixpkgs.nixlore.dev>
In-Reply-To: <600018@nixpkgs.nixlore.dev>
References: <600018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600018/commits/1d46b4ef6f65bbe9cdea513a8a8fb67cadb86d17
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/agentclientprotocol/python-sdk/compare/0.12.1...1.0.0

Changelog: https://github.com/agentclientprotocol/python-sdk/releases/tag/1.0.0
---
 .../agent-client-protocol/default.nix         | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index 3a1703ce8557..d25a7e8ffd02 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -8,11 +8,13 @@
 
   # dependencies
   pydantic,
+  pydantic-core,
 
   # optional-dependencies
-  h2,
-  httpx,
+  httpx2,
+  logfire,
   opentelemetry-sdk,
+  starlette,
   websockets,
 
   # tests
@@ -23,32 +25,42 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "0.12.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "python-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-GBMzhDHOiXGQDyHtDEBpGL4SH/I16Zh/QMePhiLHJSE=";
+    hash = "sha256-p7Q796nFjuutBb6/cfJ799vTJU2LSbDq/8CNdbnFX9E=";
   };
 
   build-system = [
     pdm-backend
   ];
 
+  # pyproject.toml still says 0.12.1
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "0.12.1"' \
+        'version = "${finalAttrs.version}"'
+  '';
+
   dependencies = [
     pydantic
+    pydantic-core
   ];
 
   optional-dependencies = {
     http = [
-      h2
-      httpx
+      httpx2
+      starlette
       websockets
-    ];
+    ]
+    ++ httpx2.optional-dependencies.http2;
     logfire = [
-      # logfire (unpackaged)
+      logfire
       opentelemetry-sdk
     ];
   };
@@ -67,6 +79,11 @@ buildPythonPackage (finalAttrs: {
     "test_spawn_agent_process_roundtrip"
   ];
 
+  disabledTestPaths = [
+    # Tests the schema code generator (requires datamodel-code-generator)
+    "tests/test_gen_all.py"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
