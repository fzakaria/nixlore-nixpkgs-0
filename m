From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feedparser-sgmllib: init at 2.1.0
Date: Mon, 10 Aug 2026 18:11:05 +0000
Message-ID: <551220.patch.98a5088236f6@nixpkgs.nixlore.dev>
In-Reply-To: <551220@nixpkgs.nixlore.dev>
References: <551220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551220/commits/98a5088236f65365df5054144ee683a96ea28086
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 .../feedparser-sgmllib/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/feedparser-sgmllib/default.nix

diff --git a/pkgs/development/python-modules/feedparser-sgmllib/default.nix b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
new file mode 100644
index 000000000000..41d1748ff1c4
--- /dev/null
+++ b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "feedparser-sgmllib";
+  version = "2.1.0";
+  pyproject = true;
+  src = fetchPypi {
+    pname = "feedparser_sgmllib";
+    inherit version;
+    hash = "sha256-YfrPKRjEOJtbAHFPdsXgNDH/zZTNH1HWV+3WzXw5ZXk=";
+  };
+  build-system = [ poetry-core ];
+  dependencies = [ ];
+
+  doCheck = true;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "feedparser_sgmllib" ];
+
+  meta = {
+    homepage = "https://pypi.org/project/feedparser-sgmllib/";
+    changelog = "https://github.com/python-syndication/feedparser-sgmllib/releases/tag/v${version}";
+
+    description = "Python 3 port of sgmllib designed for use with feedparser";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ ar4m1s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..e48b0b2179df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5969,6 +5969,8 @@ self: super: with self; {
 
   feedparser = callPackage ../development/python-modules/feedparser { };
 
+  feedparser-sgmllib = callPackage ../development/python-modules/feedparser-sgmllib { };
+
   fenics-basix = callPackage ../development/python-modules/fenics-basix { };
 
   fenics-dolfinx = callPackage ../development/python-modules/fenics-dolfinx { };
