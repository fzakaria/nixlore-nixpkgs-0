From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pypcode: init at 3.3.3
Date: Sat, 07 Mar 2026 09:06:54 +0000
Message-ID: <497495.patch.baf796acfde1@nixpkgs.nixlore.dev>
In-Reply-To: <497495@nixpkgs.nixlore.dev>
References: <497495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497495/commits/baf796acfde1d36b5fba4b0c79074cbe9843e83a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypcode/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypcode/default.nix

diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
new file mode 100644
index 000000000000..9d8c15e90905
--- /dev/null
+++ b/pkgs/development/python-modules/pypcode/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  cmake,
+  setuptools,
+  nanobind,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "pypcode";
+  version = "3.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-m3Ee1n6TIbcihTwz1ihpn10gC1YsSlFO17Gj0QVya2A=";
+  };
+
+  build-system = [
+    cmake
+    setuptools
+    nanobind
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pypcode" ];
+
+  preCheck = ''
+    cd ..
+  '';
+
+  meta = {
+    description = "Machine code disassembly and IR translation library";
+    homepage = "https://github.com/angr/pypcode";
+    license = with lib.licenses; [
+      bsd2
+      asl20
+      zlib
+    ];
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..93e8af52ce81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14430,6 +14430,8 @@ self: super: with self; {
 
   pypck = callPackage ../development/python-modules/pypck { };
 
+  pypcode = callPackage ../development/python-modules/pypcode { };
+
   pypdf = callPackage ../development/python-modules/pypdf { };
 
   pypdf2 = callPackage ../development/python-modules/pypdf2 { };
