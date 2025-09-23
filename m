From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.price-parser: init at 0.4.0
Date: Tue, 23 Sep 2025 23:32:43 +0000
Message-ID: <445661.patch.dcbdd66331ba@nixpkgs.nixlore.dev>
In-Reply-To: <445661@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661/commits/dcbdd66331ba18e0354183ef8df554ee3ed819d0
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestion from @uninsane

Co-authored-by: Colin <accounts.github@uninsane.org>
---
 .../python-modules/price-parser/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/price-parser/default.nix

diff --git a/pkgs/development/python-modules/price-parser/default.nix b/pkgs/development/python-modules/price-parser/default.nix
new file mode 100644
index 000000000000..c2baaced3afb
--- /dev/null
+++ b/pkgs/development/python-modules/price-parser/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  pytest-cov,
+  attrs,
+}:
+
+buildPythonPackage rec {
+  pname = "price-parser";
+  version = "0.4.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "scrapinghub";
+    repo = "price-parser";
+    tag = version;
+    hash = "sha256-9f/+Yw94SVvg9fl9zYR9YEMwAgKHwySG5cysPMomnA0=";
+  };
+
+  dependencies = [ attrs ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [ "price_parser" ];
+
+  meta = {
+    description = "Extract price amount and currency symbol from a raw text string";
+    homepage = "https://github.com/scrapinghub/price-parser";
+    changelog = "https://github.com/scrapinghub/price-parser/blob/${version}/CHANGES.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ thanegill ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84a5c26d774b..f03edcc57ae6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12151,6 +12151,8 @@ self: super: with self; {
 
   prettytable = callPackage ../development/python-modules/prettytable { };
 
+  price-parser = callPackage ../development/python-modules/price-parser { };
+
   primecountpy = callPackage ../development/python-modules/primecountpy { };
 
   primepy = callPackage ../development/python-modules/primepy { };
