From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_python3Packages.openai-agents:_0.18.1_=E2=86=92_0.2?= =?utf-8?q?2.2?=
Date: Tue, 25 Aug 2026 22:28:02 +0000
Message-ID: <556554.patch.b1052d4834b7@nixpkgs.nixlore.dev>
In-Reply-To: <556554@nixpkgs.nixlore.dev>
References: <556554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556554/commits/b1052d4834b7a4e9b9a0bb07cffab1e8b14f6781
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai-agents/default.nix          | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 70b3155e7003..57c53e5d9da5 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -5,22 +5,23 @@
   hatchling,
   griffelib,
   mcp,
+  nix-update-script,
   openai,
   pydantic,
   requests,
-  types-requests,
   typing-extensions,
+  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "openai-agents";
-  version = "0.18.1";
+  version = "0.22.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "openai_agents";
-    hash = "sha256-aJrYjI9kQ1QT3ecHykX7QtVSF/9u9jqrPWOMM/eOBL8=";
+    hash = "sha256-EuItjoRowJeFbWZMqC/ooCmMPGZs/c8qbgPJUN+TtFs=";
   };
 
   build-system = [
@@ -33,14 +34,16 @@ buildPythonPackage (finalAttrs: {
     openai
     pydantic
     requests
-    types-requests
     typing-extensions
+    websockets
   ];
 
   pythonImportsCheck = [
     "agents"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/openai/openai-agents-python/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/openai/openai-agents-python";
