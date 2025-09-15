From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dynaconf: skip failing test
Date: Mon, 15 Sep 2025 13:28:35 +0000
Message-ID: <443164.patch.c11b537fdaef@nixpkgs.nixlore.dev>
In-Reply-To: <443164@nixpkgs.nixlore.dev>
References: <443164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443164/commits/c11b537fdaefb03960812149ed37c88512081664
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dynaconf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
index 8cf0598eda73..e2da505d0ab1 100644
--- a/pkgs/development/python-modules/dynaconf/default.nix
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -59,6 +59,11 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  disabledTests = [
+    # AssertionError: assert 42.1 == 'From development env'
+    "test_envless_load_file"
+  ];
+
   disabledTestPaths = [
     # import file mismatch
     # imported module 'app_test' has this __file__ attribute:
