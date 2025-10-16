From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.holistic-trace-analysis: disable test on Darwin that assumes filesystem layout
Date: Thu, 16 Oct 2025 20:28:49 +0000
Message-ID: <452716.patch.0df985d86d94@nixpkgs.nixlore.dev>
In-Reply-To: <452716@nixpkgs.nixlore.dev>
References: <452716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452716/commits/0df985d86d9456fd6f63843b97791a44a4daf51c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/holistic-trace-analysis/default.nix    | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/holistic-trace-analysis/default.nix b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
index 1e977ccf99c7..158f787a57bb 100644
--- a/pkgs/development/python-modules/holistic-trace-analysis/default.nix
+++ b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
@@ -1,8 +1,9 @@
 {
+  lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   jupyterlab,
-  lib,
   numpy,
   pandas,
   plotly,
@@ -37,6 +38,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Makes assumptions about the filesystem layout
+    "tests/test_config.py"
+  ];
+
   pythonImportsCheck = [ "hta" ];
 
   meta = {
