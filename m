From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python315Packages.tkinter: disable tests
Date: Sat, 21 Nov 2026 22:08:34 +0000
Message-ID: <591501.patch.90b87c629ae1@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/90b87c629ae16c8416c8711caec36a2fc7ceb493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traceback (most recent call last):
  File "/build/Python-3.15.2/Lib/test/test_tkinter/support.py", line 24, in setUpClass
    assert cls.wantobjects == int(support.get_resource_value('wantobjects'))
                              ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
---
 pkgs/development/python-modules/tkinter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 18aa72705dd5..aa3054351fd6 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -74,6 +74,8 @@ buildPythonPackage {
 
   nativeCheckInputs = lib.optional stdenv.hostPlatform.isLinux xvfb-run;
 
+  doCheck = pythonOlder "3.15"; # TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
+
   preCheck = ''
     cd "$python_src"/Lib
     export HOME=$TMPDIR
