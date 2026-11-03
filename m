From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqliteschema: declare optional dependencies
Date: Tue, 03 Nov 2026 06:27:05 +0000
Message-ID: <582559.patch.cf44a3b07860@nixpkgs.nixlore.dev>
In-Reply-To: <582559@nixpkgs.nixlore.dev>
References: <582559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582559/commits/cf44a3b078601e6f797d9197b0daba6e292d9a35
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqliteschema/default.nix         | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
index a98456c62332..b1f4a2ca51b5 100644
--- a/pkgs/development/python-modules/sqliteschema/default.nix
+++ b/pkgs/development/python-modules/sqliteschema/default.nix
@@ -2,7 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  loguru,
   mbstrdecoder,
+  pytablewriter,
   setuptools,
   setuptools-scm,
   simplesqlite,
@@ -39,11 +41,20 @@ buildPythonPackage (finalAttrs: {
     typepy
   ];
 
+  optional-dependencies = {
+    cli =
+      finalAttrs.passthru.optional-dependencies.dumps
+      ++ finalAttrs.passthru.optional-dependencies.logging;
+    dumps = [ pytablewriter ];
+    logging = [ loguru ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     simplesqlite
     sqliteschema
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
 
   pythonImportsCheck = [ "sqliteschema" ];
 
