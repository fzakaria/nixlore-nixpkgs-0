From: "Rutwik Shrikant" <rutwik1221@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.efficient-apriori: init at 2.0.6
Date: Wed, 16 Sep 2026 06:28:25 +0000
Message-ID: <563786.patch.804c58dca3f8@nixpkgs.nixlore.dev>
In-Reply-To: <563786@nixpkgs.nixlore.dev>
References: <563786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563786/commits/804c58dca3f8c4b1ec9a087a5dd084a1e847ba56
X-GitHub-Login: rutwik1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../efficient-apriori/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/efficient-apriori/default.nix

diff --git a/pkgs/development/python-modules/efficient-apriori/default.nix b/pkgs/development/python-modules/efficient-apriori/default.nix
new file mode 100644
index 000000000000..55a91a1484ee
--- /dev/null
+++ b/pkgs/development/python-modules/efficient-apriori/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "efficient-apriori";
+  version = "2.0.6";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "efficient_apriori";
+    inherit version;
+    hash = "sha256-WtjOS0+K7lPMDvmagEFFBxvYvdZS/ft4zfLkODG6rW4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "efficient_apriori"
+  ];
+
+  meta = {
+    description = "An efficient Python implementation of the Apriori algorithm";
+    homepage = "https://github.com/tommyod/Efficient-Apriori";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rutwik1221 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0bfde2d0bc2..29b7b786989c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5437,6 +5437,8 @@ self: super: with self; {
 
   effect = callPackage ../development/python-modules/effect { };
 
+  efficient-apriori = callPackage ../development/python-modules/efficient-apriori { };
+
   egauge-async = callPackage ../development/python-modules/egauge-async { };
 
   eggdeps = callPackage ../development/python-modules/eggdeps { };
