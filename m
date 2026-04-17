From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-test-driver: run pytestCheckHook with warning=error
Date: Fri, 17 Apr 2026 12:35:36 +0000
Message-ID: <510884.patch.742af4f49552@nixpkgs.nixlore.dev>
In-Reply-To: <510884@nixpkgs.nixlore.dev>
References: <510884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510884/commits/742af4f49552ed050c445755d4f8353b66f8f892
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index c35bb5560c20..973473fc6ebb 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pytestCheckHook,
 
   buildPythonApplication,
   colorama,
@@ -73,19 +74,26 @@ buildPythonApplication {
   doCheck = true;
 
   nativeCheckInputs = [
-    python.pkgs.pytest
     ruff
     ty
+    pytestCheckHook
   ];
 
-  checkPhase = ''
+  pythonImportsCheck = [
+    "test_driver.driver"
+    "test_driver.machine"
+  ];
+
+  pytestFlags = [
+    "-W error"
+  ];
+
+  preCheck = ''
     echo -e "\x1b[32m## run ty\x1b[0m"
     ty check --error-on-warning test_driver extract-docstrings.py
     echo -e "\x1b[32m## run ruff check\x1b[0m"
     ruff check .
     echo -e "\x1b[32m## run ruff format\x1b[0m"
     ruff format --check --diff .
-    echo -e "\x1b[32m## run pytest\x1b[0m"
-    pytest
   '';
 }
