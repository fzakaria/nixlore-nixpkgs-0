From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyrepetierng: init at 0.1.0
Date: Mon, 11 Aug 2025 05:40:13 +0000
Message-ID: <432705.patch.d5f29a5b5504@nixpkgs.nixlore.dev>
In-Reply-To: <432705@nixpkgs.nixlore.dev>
References: <432705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432705/commits/d5f29a5b5504fd7f4185cb48db6a70b4cb4cc882
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrepetierng/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrepetierng/default.nix

diff --git a/pkgs/development/python-modules/pyrepetierng/default.nix b/pkgs/development/python-modules/pyrepetierng/default.nix
new file mode 100644
index 000000000000..c919e34f9608
--- /dev/null
+++ b/pkgs/development/python-modules/pyrepetierng/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyrepetierng";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0+Qr2yrjk1/K4Yg55d8sdmI6BtBYI76DCQiPlp6dzrc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyrepetierng" ];
+
+  meta = {
+    description = "An updated python Repetier-Server library based on Mtrabs library";
+    homepage = "https://github.com/ShadowBr0ther/pyrepetier-ng";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..222e86a36b96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13772,6 +13772,8 @@ self: super: with self; {
     inherit (pkgs) mesa;
   };
 
+  pyrepetierng = callPackage ../development/python-modules/pyrepetierng { };
+
   pyrevolve = callPackage ../development/python-modules/pyrevolve { };
 
   pyrfc3339 = callPackage ../development/python-modules/pyrfc3339 { };
