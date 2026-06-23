From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cattrs: 25.3.0 -> 26.1.0
Date: Tue, 23 Jun 2026 18:12:50 +0000
Message-ID: <534685.patch.6def96519468@nixpkgs.nixlore.dev>
In-Reply-To: <534685@nixpkgs.nixlore.dev>
References: <534685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534685/commits/6def965194683a097ec6170edf4b0c47f59055f6
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-attrs/cattrs/blob/v26.1.0/HISTORY.md
---
 .../python-modules/cattrs/default.nix            | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index 078a9fc50324..8138c2715579 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -16,6 +16,8 @@
   pytestCheckHook,
   pythonAtLeast,
   pyyaml,
+  tomli,
+  tomli-w,
   tomlkit,
   typing-extensions,
   ujson,
@@ -23,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "cattrs";
-  version = "25.3.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -43,6 +45,15 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  optional-dependencies = {
+    tomllib = [
+      tomli-w
+    ]
+    ++ lib.optionals (!pythonAtLeast "3.11") [
+      tomli
+    ];
+  };
+
   nativeCheckInputs = [
     cbor2
     hypothesis
@@ -56,7 +67,8 @@ buildPythonPackage rec {
     pyyaml
     tomlkit
     ujson
-  ];
+  ]
+  ++ optional-dependencies.tomllib;
 
   postPatch = ''
     substituteInPlace pyproject.toml \
