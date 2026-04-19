From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-lsp-server: fix build on x86_64-darwin
Date: Sun, 19 Apr 2026 19:32:01 +0000
Message-ID: <511527.patch.b0171edfa35e@nixpkgs.nixlore.dev>
In-Reply-To: <511527@nixpkgs.nixlore.dev>
References: <511527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511527/commits/b0171edfa35ea5fc1553fedfdf1921e246f73c8c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-lsp-server/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index 92e1c37b5358..7d4f27a018f0 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -124,6 +125,10 @@ buildPythonPackage rec {
 
     # AttributeError: 'NoneType' object has no attribute 'plugin_manager'
     "test_missing_message"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # TimeoutError: rope/autoimport is slow under Nix's fs isolation on darwin
+    "test_autoimport_code_actions_and_completions_for_notebook_document"
   ];
 
   pythonImportsCheck = [
