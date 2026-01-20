From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.pytest-doctestplus: handle ufunc lineno
Date: Tue, 20 Jan 2026 10:46:58 +0000
Message-ID: <481916.patch.e425f6497c55@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916/commits/e425f6497c55348fa568139a10a8bce07d753efa
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-doctestplus/default.nix |  4 ++++
 .../pytest-doctestplus/ufunc-lineno.patch         | 15 +++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-doctestplus/ufunc-lineno.patch

diff --git a/pkgs/development/python-modules/pytest-doctestplus/default.nix b/pkgs/development/python-modules/pytest-doctestplus/default.nix
index d6a010793db0..f9c3e4a53493 100644
--- a/pkgs/development/python-modules/pytest-doctestplus/default.nix
+++ b/pkgs/development/python-modules/pytest-doctestplus/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-hKxTniN7BHDdIHqxNGOuvD7Rk5ChSh1Zn6fo6G+Uty4=";
   };
 
+  patches = [
+    ./ufunc-lineno.patch
+  ];
+
   postPatch = ''
     substituteInPlace pytest_doctestplus/plugin.py \
       --replace-fail '"git"' '"${lib.getExe gitMinimal}"'
diff --git a/pkgs/development/python-modules/pytest-doctestplus/ufunc-lineno.patch b/pkgs/development/python-modules/pytest-doctestplus/ufunc-lineno.patch
new file mode 100644
index 000000000000..ff9e1ca40a93
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-doctestplus/ufunc-lineno.patch
@@ -0,0 +1,15 @@
+--- a/pytest_doctestplus/plugin.py
++++ b/pytest_doctestplus/plugin.py
+@@ -831,6 +831,12 @@
+     def __init__(self, *args, doctest_ufunc=False, **kwargs):
+         super().__init__(*args, **kwargs)
+         self._doctest_ufunc = doctest_ufunc
++
++    def _find_lineno(self, obj, source_lines):
++        try:
++            return super()._find_lineno(obj, source_lines)
++        except AttributeError:
++            return 0
+ 
+     @classmethod
+     def check_required_modules(cls, mods):
