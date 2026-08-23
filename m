From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pypdfium2: skip test that does not work on ZFS
Date: Sun, 23 Aug 2026 20:27:02 +0000
Message-ID: <555847.patch.39ea295047ef@nixpkgs.nixlore.dev>
In-Reply-To: <555847@nixpkgs.nixlore.dev>
References: <555847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555847/commits/39ea295047ef6ec1028bdad1b535925eebaa0f59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d923aeab060c5e053e58b6b39b22ea224c559003)
---
 pkgs/development/python-modules/pypdfium2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 09795d6263ba..b1f7b13c8da0 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -84,6 +84,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # does not work on ZFS with normalization
+    "tests/test_opener.py::test_open_garbled_filename"
+  ];
+
   pythonImportsCheck = [
     "pypdfium2"
   ];
