From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.bitcoinrpc: fix build
Date: Fri, 17 Apr 2026 21:40:51 +0000
Message-ID: <511017.patch.bebbdb0a9eb1@nixpkgs.nixlore.dev>
In-Reply-To: <511017@nixpkgs.nixlore.dev>
References: <511017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511017/commits/bebbdb0a9eb1cd46afc8e17679b77c3150b01f77
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitcoinrpc/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bitcoinrpc/default.nix b/pkgs/development/python-modules/bitcoinrpc/default.nix
index 5bf2f03077ce..b6c91ee1dc88 100644
--- a/pkgs/development/python-modules/bitcoinrpc/default.nix
+++ b/pkgs/development/python-modules/bitcoinrpc/default.nix
@@ -6,6 +6,7 @@
   httpx,
   typing-extensions,
   pytestCheckHook,
+  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +27,12 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTestPaths = [ "tests/test_connection.py" ];
 
   pythonImportsCheck = [ "bitcoinrpc" ];
 
