From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.sqlalchemy-utc: fix 3.14 build
Date: Sun, 05 Apr 2026 16:59:48 +0000
Message-ID: <506999.patch.6642ca4854be@nixpkgs.nixlore.dev>
In-Reply-To: <506999@nixpkgs.nixlore.dev>
References: <506999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506999/commits/6642ca4854be0607458ae90e8789c0632cad7ab6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlalchemy-utc/default.nix       |  2 ++
 .../sqlalchemy-utc/python314-compat.patch           | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-utc/python314-compat.patch

diff --git a/pkgs/development/python-modules/sqlalchemy-utc/default.nix b/pkgs/development/python-modules/sqlalchemy-utc/default.nix
index c1b5f9a41ff4..bea5ee19946b 100644
--- a/pkgs/development/python-modules/sqlalchemy-utc/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utc/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
   patches = [
     # https://github.com/spoqa/sqlalchemy-utc/pull/20
     ./sqlalchemy2-compat.patch
+    # https://github.com/spoqa/sqlalchemy-utc/pull/21\
+    ./python314-compat.patch
   ];
 
   build-system = [
diff --git a/pkgs/development/python-modules/sqlalchemy-utc/python314-compat.patch b/pkgs/development/python-modules/sqlalchemy-utc/python314-compat.patch
new file mode 100644
index 000000000000..4d8e08137ddf
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-utc/python314-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 2da8f43..1927e60 100644
+--- a/setup.py
++++ b/setup.py
+@@ -34,7 +34,7 @@ def get_version():
+             continue
+         target, = node.targets
+         if isinstance(target, ast.Name) and target.id == '__version__':
+-            return node.value.s
++            return node.value.value
+ 
+ 
+ install_requires = ['setuptools', 'SQLAlchemy >= 0.9.0']
