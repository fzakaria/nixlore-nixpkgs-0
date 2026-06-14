From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unearth: fix tests with new pacakging 26.0
Date: Sun, 14 Jun 2026 19:17:18 +0000
Message-ID: <531757.patch.156fc2d156b5@nixpkgs.nixlore.dev>
In-Reply-To: <531757@nixpkgs.nixlore.dev>
References: <531757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531757/commits/156fc2d156b5faad505f99bdd651d30905a26627
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...0001-fix-support-packaging-26.0-changes.patch | 16 ++++++++++++++++
 .../python-modules/unearth/default.nix           |  4 ++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/unearth/0001-fix-support-packaging-26.0-changes.patch

diff --git a/pkgs/development/python-modules/unearth/0001-fix-support-packaging-26.0-changes.patch b/pkgs/development/python-modules/unearth/0001-fix-support-packaging-26.0-changes.patch
new file mode 100644
index 000000000000..97cf11cb08d0
--- /dev/null
+++ b/pkgs/development/python-modules/unearth/0001-fix-support-packaging-26.0-changes.patch
@@ -0,0 +1,16 @@
+# From https://github.com/frostming/unearth/commit/69ece0800edeefb1daf035bb0ee348e17a4393fd
+
+--- a/tests/test_evaluator.py
++++ b/tests/test_evaluator.py
+@@ -251,9 +251,9 @@
+         ("8.1.3", ">=8.0", None, True),
+         ("7.1", ">=8.0", None, False),
+         ("8.0.0a0", ">=8.0.0dev0", None, True),
+-        ("8.0.0dev0", ">=7", None, False),
++        ("8.0.0dev0", ">=7", False, False),
+         ("8.0.0dev0", ">=7", True, True),
+-        ("8.0.0a0", "", None, False),
++        ("8.0.0a0", "", False, False),
+         ("8.0.0a0", ">=8.0.0dev0", False, False),
+     ],
+ )
diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
index 8ff4f4590a36..b965faf386f3 100644
--- a/pkgs/development/python-modules/unearth/default.nix
+++ b/pkgs/development/python-modules/unearth/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-HlPX9S9G3V+HXnf/HFWxJHfiFaCS5LZsl2SnffSptSA=";
   };
 
+  patches = [
+    ./0001-fix-support-packaging-26.0-changes.patch
+  ];
+
   build-system = [ pdm-backend ];
 
   dependencies = [
