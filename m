From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.caido-sdk-client: enable tests
Date: Sun, 19 Jul 2026 01:00:13 +0000
Message-ID: <543376.patch.b320e3850887@nixpkgs.nixlore.dev>
In-Reply-To: <543376@nixpkgs.nixlore.dev>
References: <543376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543376/commits/b320e3850887526aabfd4e0c0f9362cadede3dc7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/caido-sdk-client/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-sdk-client/default.nix b/pkgs/development/python-modules/caido-sdk-client/default.nix
index 0abfd8b5cd62..3a33f1f953ce 100644
--- a/pkgs/development/python-modules/caido-sdk-client/default.nix
+++ b/pkgs/development/python-modules/caido-sdk-client/default.nix
@@ -7,6 +7,8 @@
   nix-update-script,
   pydantic,
   uv-build,
+  pytestCheckHook,
+  pytest-asyncio,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -39,8 +41,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "caido_sdk_client" ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
 
   passthru.updateScript = nix-update-script { };
 
