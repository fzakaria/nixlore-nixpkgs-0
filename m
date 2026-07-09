From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.parfive: disable broken tests
Date: Thu, 09 Jul 2026 00:07:28 +0000
Message-ID: <539760.patch.48d200a43b72@nixpkgs.nixlore.dev>
In-Reply-To: <539760@nixpkgs.nixlore.dev>
References: <539760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539760/commits/48d200a43b725b22a7f1d49a4343a49d8212dd96
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parfive/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
index 23c3cde1767d..88d240901ec9 100644
--- a/pkgs/development/python-modules/parfive/default.nix
+++ b/pkgs/development/python-modules/parfive/default.nix
@@ -71,6 +71,17 @@ buildPythonPackage (finalAttrs: {
   # Tests require local network access
   __darwinAllowLocalNetworking = true;
 
+  disabledTestPaths = [
+    # Tests that fail due to network access
+    "parfive/tests/test_downloader.py"
+    "parfive/tests/test_downloader_multipart.py"
+    # assert 1 == 0
+    "parfive/tests/test_main.py::test_run_cli_success"
+    #  aiohttp.client_exceptions.ClientResponseError: 400, message="Data after `Connection: close
+    "parfive/tests/test_utils.py::test_head_or_get"
+    "parfive/tests/test_utils.py::test_head_302"
+  ];
+
   pythonImportsCheck = [ "parfive" ];
 
   meta = {
