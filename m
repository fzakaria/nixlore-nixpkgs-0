From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.concurrent-log-handler: run tests
Date: Wed, 14 Oct 2026 19:48:20 +0000
Message-ID: <574120.patch.4718725655a9@nixpkgs.nixlore.dev>
In-Reply-To: <574120@nixpkgs.nixlore.dev>
References: <574120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574120/commits/4718725655a90a20be9c67af8bb7cf68e3a240f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/concurrent-log-handler/default.nix      | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/concurrent-log-handler/default.nix b/pkgs/development/python-modules/concurrent-log-handler/default.nix
index 58ed9aab6fda..0fc1e695245f 100644
--- a/pkgs/development/python-modules/concurrent-log-handler/default.nix
+++ b/pkgs/development/python-modules/concurrent-log-handler/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   hatchling,
   portalocker,
+  pytest-mock,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -24,7 +26,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "concurrent_log_handler" ];
 
-  doCheck = false; # upstream has no tests
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
 
   meta = {
     changelog = "https://github.com/Preston-Landers/concurrent-log-handler/blob/${finalAttrs.src.tag}/CHANGELOG.md";
