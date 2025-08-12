From: "David Wronek" <david@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.liblp: init at 1.0.2
Date: Tue, 12 Aug 2025 08:17:37 +0000
Message-ID: <433030.patch.0b7c1f63cfde@nixpkgs.nixlore.dev>
In-Reply-To: <433030@nixpkgs.nixlore.dev>
References: <433030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433030/commits/0b7c1f63cfdea2d41f62037e9d4a9fee8789c4a5
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david@mainlining.org>
---
 .../python-modules/liblp/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/liblp/default.nix

diff --git a/pkgs/development/python-modules/liblp/default.nix b/pkgs/development/python-modules/liblp/default.nix
new file mode 100644
index 000000000000..74a5154e4aa2
--- /dev/null
+++ b/pkgs/development/python-modules/liblp/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "liblp";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sebaubuntu-python";
+    repo = "liblp";
+    tag = "v${version}";
+    hash = "sha256-F30D2mYUYPupbr8OsrcrN6wQ639L5OlzQw/FrxPCsC4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "liblp" ];
+
+  meta = {
+    description = "Android logical partitions library ported from C++ to Python";
+    homepage = "https://github.com/sebaubuntu-python/liblp";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "lpunpack";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25391cad8ac1..a0b8ee967d66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8136,6 +8136,8 @@ self: super: with self; {
 
   liblarch = callPackage ../development/python-modules/liblarch { };
 
+  liblp = callPackage ../development/python-modules/liblp { };
+
   liblzfse = callPackage ../development/python-modules/liblzfse { inherit (pkgs) lzfse; };
 
   libmambapy = callPackage ../development/python-modules/libmambapy { };
