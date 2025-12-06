From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] knot-resolver-manager_6: run tests
Date: Sat, 06 Dec 2025 00:13:57 +0000
Message-ID: <468271.patch.55f51109de0f@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/55f51109de0fd58e3d87d8cd4f410d3be59d84db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fd1ffd843bf928805631ff11849b499ad515c3b)
---
 .../kn/knot-resolver-manager_6/package.nix    | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 851dec44dfa1..af9b5e558b00 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -38,9 +38,8 @@ python3Packages.buildPythonPackage {
     typing-extensions
   ];
 
-  doCheck = false; # FIXME
-  checkInputs = with python3Packages; [
-    python3Packages.augeas
+  nativeCheckInputs = with python3Packages; [
+    augeas
     dnspython
     lief
     pytestCheckHook
@@ -50,6 +49,24 @@ python3Packages.buildPythonPackage {
     toml
   ];
 
+  preCheck = ''
+    mkdir -p /tmp
+  '';
+
+  disabledTestPaths = [
+    # FileNotFoundError: [Errno 2] No such file or directory: '/tmp/pytest-kresd-portdir/11076'
+    "tests/pytests/test_conn_mgmt.py"
+    "tests/pytests/test_edns.py"
+    "tests/pytests/test_prefix.py"
+    "tests/pytests/test_tls.py"
+  ];
+
+  disabledTests = [
+    # FileNotFoundError: [Errno 2] No such file or directory: '/tmp/pytest-kresd-portdir/11076'
+    "test_proxy_random_close"
+    "test_proxy_rehandshake_tls12"
+  ];
+
   meta = knot-resolver_6.meta // {
     mainProgram = "knot-resolver";
   };
