From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupyterlab-server: disable test broken by tornado 6.6
Date: Tue, 01 Dec 2026 16:08:10 +0000
Message-ID: <596160.patch.38f594ba2769@nixpkgs.nixlore.dev>
In-Reply-To: <596160@nixpkgs.nixlore.dev>
References: <596160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596160/commits/38f594ba2769d69159af0dc46925d083a300a587
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_themes_handler constructs an HTTPServerRequest without start_line,
which emits a DeprecationWarning since tornado 6.6. The test suite turns
warnings into errors, so the test fails. Runtime behaviour is unaffected.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/jupyterlab-server/default.nix            | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlab-server/default.nix b/pkgs/development/python-modules/jupyterlab-server/default.nix
index b091c9a92abf..de8828aaa951 100644
--- a/pkgs/development/python-modules/jupyterlab-server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-server/default.nix
@@ -83,6 +83,12 @@ buildPythonPackage (finalAttrs: {
     "tests/test_translation_api.py"
   ];
 
+  disabledTests = [
+    # Constructs an HTTPServerRequest without start_line, which emits a
+    # DeprecationWarning since tornado 6.6; the test suite turns warnings into errors
+    "test_themes_handler"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
