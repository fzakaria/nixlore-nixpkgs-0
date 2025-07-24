From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.bitcoinrpc: fix missing pytest plugin, skip integration tests that require a daemon
Date: Thu, 24 Jul 2025 08:48:07 +0000
Message-ID: <427999.patch.57c174bb7a6c@nixpkgs.nixlore.dev>
In-Reply-To: <427999@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999/commits/57c174bb7a6c596b805824d914bea34df373d599
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitcoinrpc/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bitcoinrpc/default.nix b/pkgs/development/python-modules/bitcoinrpc/default.nix
index 5bf2f03077ce..8e2dd8cbe99e 100644
--- a/pkgs/development/python-modules/bitcoinrpc/default.nix
+++ b/pkgs/development/python-modules/bitcoinrpc/default.nix
@@ -5,6 +5,7 @@
   orjson,
   httpx,
   typing-extensions,
+  pytest-asyncio,
   pytestCheckHook,
 }:
 
@@ -26,7 +27,14 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "-m='not integration'"
+  ];
 
   pythonImportsCheck = [ "bitcoinrpc" ];
 
