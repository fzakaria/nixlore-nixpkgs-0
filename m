From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.trianglesolver: init at 1.2
Date: Wed, 13 Aug 2025 00:57:27 +0000
Message-ID: <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247/commits/7525696a119359e6bb34e5603f9af4f1fbeaff6a
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trianglesolver/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/trianglesolver/default.nix

diff --git a/pkgs/development/python-modules/trianglesolver/default.nix b/pkgs/development/python-modules/trianglesolver/default.nix
new file mode 100644
index 000000000000..09ee5c7a230c
--- /dev/null
+++ b/pkgs/development/python-modules/trianglesolver/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "trianglesolver";
+  version = "1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SvGKreV51cDWQ4mz5lrq8Gz/JjGXYszYWeMmhVmnauo=";
+  };
+
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python -c 'import trianglesolver; trianglesolver.run_lots_of_tests()'
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Finds all the sides and angles of a triangle, if you know some of the sides and/or angles";
+    homepage = "https://pypi.org/project/trianglesolver/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tnytown ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40b9b4f175c2..3332c2b9fc2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19380,6 +19380,8 @@ self: super: with self; {
     pinentry = pkgs.pinentry-curses;
   };
 
+  trianglesolver = callPackage ../development/python-modules/trianglesolver { };
+
   trie = callPackage ../development/python-modules/trie { };
 
   triggercmd = callPackage ../development/python-modules/triggercmd { };
