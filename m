From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-tds: fix build by skipping live-server tests
Date: Sun, 10 May 2026 06:57:22 +0000
Message-ID: <518604.patch.26ea03ba411b@nixpkgs.nixlore.dev>
In-Reply-To: <518604@nixpkgs.nixlore.dev>
References: <518604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518604/commits/26ea03ba411b9c3a95b72c165a30155b9ca0d70c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-tds/default.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/python-tds/default.nix b/pkgs/development/python-modules/python-tds/default.nix
index 1b6fa7f8d92d..47a92955dd7f 100644
--- a/pkgs/development/python-modules/python-tds/default.nix
+++ b/pkgs/development/python-modules/python-tds/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
       --replace-fail "version.get_git_version()" '"${version}"'
   '';
 
+  preCheck = ''
+    # upstream conftest.py crashes without pytest-mypy installed
+    rm conftest.py
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ six ];
@@ -42,6 +47,15 @@ buildPythonPackage rec {
     cryptography
   ];
 
+  disabledTestPaths = [
+    # requires live SQL Server / sqlalchemy fixtures
+    "tests/connected_test.py"
+    "tests/fedauth_test.py"
+    "tests/sqlalchemy_test.py"
+    "tests/transaction_test.py"
+    "tests/types_test.py"
+  ];
+
   disabledTests = [
     # ImportError: To use NTLM authentication you need to install ntlm-auth module
     # ntlm-auth has been removed from nixpkgs
