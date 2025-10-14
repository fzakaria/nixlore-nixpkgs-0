From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.msgspec: add 'optional-dependencies'
Date: Tue, 14 Oct 2025 09:39:08 +0000
Message-ID: <451915.patch.d30c263096c6@nixpkgs.nixlore.dev>
In-Reply-To: <451915@nixpkgs.nixlore.dev>
References: <451915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451915/commits/d30c263096c695ef258b0f5e715a8ab01c7fcead
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/msgspec/default.nix        | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 44bc828d3625..9ed38523bc29 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -3,7 +3,22 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  attrs,
+  coverage,
+  furo,
+  ipython,
+  msgpack,
+  mypy,
+  pre-commit,
+  pyright,
+  pytest,
+  pyyaml,
   setuptools,
+  sphinx,
+  sphinx-copybutton,
+  sphinx-design,
+  tomli,
+  tomli-w,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +41,36 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  optional-dependencies = {
+    dev = [
+      coverage
+      mypy
+      pre-commit
+      pyright
+    ]
+    ++ optional-dependencies.doc
+    ++ optional-dependencies.test;
+    doc = [
+      furo
+      ipython
+      sphinx
+      sphinx-copybutton
+      sphinx-design
+    ];
+    test = [
+      attrs
+      msgpack
+      pytest
+    ]
+    ++ optional-dependencies.yaml
+    ++ optional-dependencies.toml;
+    toml = [
+      tomli-w
+    ]
+    ++ lib.optional (pythonOlder 3.11) tomli;
+    yaml = [ pyyaml ];
+  };
+
   # Requires libasan to be accessible
   doCheck = false;
 
