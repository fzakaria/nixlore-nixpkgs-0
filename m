From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.splines: init at 0.3.3
Date: Fri, 15 May 2026 18:43:50 +0000
Message-ID: <520588.patch.76067629f742@nixpkgs.nixlore.dev>
In-Reply-To: <520588@nixpkgs.nixlore.dev>
References: <520588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520588/commits/76067629f742f6d9001a10058eaa4ca456c5cdce
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/splines/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/splines/default.nix

diff --git a/pkgs/development/python-modules/splines/default.nix b/pkgs/development/python-modules/splines/default.nix
new file mode 100644
index 000000000000..921e6d9e20b7
--- /dev/null
+++ b/pkgs/development/python-modules/splines/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+}:
+
+buildPythonPackage {
+  pname = "splines";
+  version = "0.3.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "splines";
+    version = "0.3.3";
+    hash = "sha256-nZEIMD8POw4b6OAUxKckxnSmwFWKsQHhTdBMdFBcTrk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "splines" ];
+
+  meta = {
+    description = "Spline curves in Euclidean and rotation spaces";
+    homepage = "https://github.com/AudioSceneDescriptionFormat/splines";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ec0db49583a..ec31e0ee5fa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18541,6 +18541,8 @@ self: super: with self; {
 
   spinners = callPackage ../development/python-modules/spinners { };
 
+  splines = callPackage ../development/python-modules/splines { };
+
   splinter = callPackage ../development/python-modules/splinter { };
 
   splunk-sdk = callPackage ../development/python-modules/splunk-sdk { };
