From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rakopy: init at 0.0.5
Date: Mon, 29 Sep 2025 19:41:07 +0000
Message-ID: <447283.patch.ad70a1499be9@nixpkgs.nixlore.dev>
In-Reply-To: <447283@nixpkgs.nixlore.dev>
References: <447283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447283/commits/ad70a1499be95c03df52207a65bd8048f7d1bbbf
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rakopy/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/rakopy/default.nix

diff --git a/pkgs/development/python-modules/rakopy/default.nix b/pkgs/development/python-modules/rakopy/default.nix
new file mode 100644
index 000000000000..46e93f6b6645
--- /dev/null
+++ b/pkgs/development/python-modules/rakopy/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "rakopy";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gl9PsOSMhei2gVVDgJzoaqDT5l/4fP7fM+ANjUInqvw=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "rakopy" ];
+
+  meta = {
+    description = "Python library that allows you to control Rako Controls system programmatically";
+    homepage = "https://github.com/princekama/rakopy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ graham33 ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868696153ff8..80b25352e076 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15565,6 +15565,8 @@ self: super: with self; {
 
   radon = callPackage ../development/python-modules/radon { };
 
+  rakopy = callPackage ../development/python-modules/rakopy { };
+
   railroad-diagrams = callPackage ../development/python-modules/railroad-diagrams { };
 
   rainbowstream = callPackage ../development/python-modules/rainbowstream { };
