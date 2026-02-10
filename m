From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nexusrpc: Enable `checkPhase`
Date: Tue, 10 Feb 2026 13:22:15 +0000
Message-ID: <489085.patch.2e2dab644e89@nixpkgs.nixlore.dev>
In-Reply-To: <489085@nixpkgs.nixlore.dev>
References: <489085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489085/commits/2e2dab644e89408574ac4604820c9dd5fe1946ec
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nexusrpc/default.nix           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/nexusrpc/default.nix b/pkgs/development/python-modules/nexusrpc/default.nix
index de8c5f30dcbb..4adba207216b 100644
--- a/pkgs/development/python-modules/nexusrpc/default.nix
+++ b/pkgs/development/python-modules/nexusrpc/default.nix
@@ -5,6 +5,9 @@
   hatchling,
   nix-update-script,
   typing-extensions,
+  pyright,
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -20,6 +23,12 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # Patch out uv and run tests directly
+    substituteInPlace tests/test_type_errors.py \
+      --replace-fail '["uv", "run", "pyright",' '["pyright",'
+  '';
+
   build-system = [
     hatchling
   ];
@@ -28,6 +37,12 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  nativeCheckInputs = [
+    pyright
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "nexusrpc"
   ];
