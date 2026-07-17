From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pyca: run tests
Date: Fri, 17 Jul 2026 23:39:08 +0000
Message-ID: <543086.patch.6c40cda108ef@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086/commits/6c40cda108ef4c20fc94c14a6859afd3000c7ff1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does indeed not support sqlalchemy v2
---
 pkgs/by-name/py/pyca/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
index 82dc9b8d2372..4269422c68ae 100644
--- a/pkgs/by-name/py/pyca/package.nix
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -12,6 +12,7 @@ let
     self = python;
     packageOverrides = self: super: {
       # pyca is incompatible with SQLAlchemy 2.0
+      # error: self.assertIn('autocommit', db.get_session().__dict__.keys())
       sqlalchemy = super.sqlalchemy_1_4;
     };
   };
@@ -77,6 +78,15 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "pyca" ];
 
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Can't pickle a lambda
+    "TestPycaMain"
+  ];
+
   passthru = {
     inherit frontend;
   };
