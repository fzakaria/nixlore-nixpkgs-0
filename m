From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.yeelightsunflower: init at 0.0.10
Date: Fri, 22 Aug 2025 06:52:39 +0000
Message-ID: <435796.patch.99fc3f4e4c04@nixpkgs.nixlore.dev>
In-Reply-To: <435796@nixpkgs.nixlore.dev>
References: <435796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435796/commits/99fc3f4e4c04c5999c2d1308c8a8780e26d800d1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yeelightsunflower/default.nix             | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/yeelightsunflower/default.nix

diff --git a/pkgs/development/python-modules/yeelightsunflower/default.nix b/pkgs/development/python-modules/yeelightsunflower/default.nix
new file mode 100644
index 000000000000..b061674e2446
--- /dev/null
+++ b/pkgs/development/python-modules/yeelightsunflower/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "yeelightsunflower";
+  version = "0.0.10";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-l4Rl6WSCK68/XBwCndonNu3kePDXfSs/uIXaCkrIT7g==";
+  };
+
+  build-system = [ setuptools ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "yeelightsunflower" ];
+
+  meta = {
+    description = "Python package for interacting with Yeelight Sunflower bulbs";
+    homepage = "https://github.com/lindsaymarkward/python-yeelight-sunflower";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aafdab065454..92c2a9bbdf73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20160,6 +20160,8 @@ self: super: with self; {
 
   yeelight = callPackage ../development/python-modules/yeelight { };
 
+  yeelightsunflower = callPackage ../development/python-modules/yeelightsunflower { };
+
   yfinance = callPackage ../development/python-modules/yfinance { };
 
   yoda = toPythonModule (pkgs.yoda.override { python3 = python; });
