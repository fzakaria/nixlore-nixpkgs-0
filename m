From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhibp: init at 4.2.0
Date: Wed, 19 Nov 2025 14:56:54 +0000
Message-ID: <463208.patch.7c3c66449dda@nixpkgs.nixlore.dev>
In-Reply-To: <463208@nixpkgs.nixlore.dev>
References: <463208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463208/commits/7c3c66449ddabc5ab0ad951f861e33956306207a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhibp/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyhibp/default.nix

diff --git a/pkgs/development/python-modules/pyhibp/default.nix b/pkgs/development/python-modules/pyhibp/default.nix
new file mode 100644
index 000000000000..7b60f7b7d6f0
--- /dev/null
+++ b/pkgs/development/python-modules/pyhibp/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyhibp";
+  version = "4.2.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    group = "kitsunix";
+    owner = "pyHIBP";
+    repo = "pyHIBP";
+    tag = "v${version}";
+    hash = "sha256-2LJA989hpG5X6o+zCTSU0RRd0Z4zd29RAtp/jBW8Clo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # All require internet access
+    "TestIsPasswordBreached"
+    "TestSuffixSearch"
+    "TestGetAllBreaches"
+    "TestGetSingleBreach"
+    "TestGetDataClasses"
+  ];
+
+  pythonImportsCheck = [ "pyhibp" ];
+
+  meta = {
+    description = "Python interface to Troy Hunt's 'Have I Been Pwned?' public API";
+    homepage = "https://gitlab.com/kitsunix/pyHIBP/pyHIBP";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a06ae263ac5..c1db49cc23db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13362,6 +13362,8 @@ self: super: with self; {
 
   pyhepmc = callPackage ../development/python-modules/pyhepmc { };
 
+  pyhibp = callPackage ../development/python-modules/pyhibp { };
+
   pyhidra = callPackage ../development/python-modules/pyhidra { };
 
   pyhik = callPackage ../development/python-modules/pyhik { };
