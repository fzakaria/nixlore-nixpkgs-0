From: "Oskar" <115482671+oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cocotbext-axi: 0.1.26
Date: Fri, 07 Nov 2025 22:39:37 +0000
Message-ID: <459598.patch.1add8ab0360d@nixpkgs.nixlore.dev>
In-Reply-To: <459598@nixpkgs.nixlore.dev>
References: <459598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459598/commits/1add8ab0360df2d0b0ff79fcd2313c082a70e22f
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cocotbext-axi/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/cocotbext-axi/default.nix

diff --git a/pkgs/development/python-modules/cocotbext-axi/default.nix b/pkgs/development/python-modules/cocotbext-axi/default.nix
new file mode 100644
index 000000000000..f14d15c1c892
--- /dev/null
+++ b/pkgs/development/python-modules/cocotbext-axi/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cocotb,
+  cocotb-bus,
+}:
+
+buildPythonPackage {
+  pname = "cocotbext-axi";
+  version = "0.1.26";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "alexforencich";
+    repo = "cocotbext-axi";
+    rev = "33f510688ab9ab7aa5f01f9c04430b7ce4885cb5";
+    hash = "sha256-NmYN87b754GxaRePLDZihns6G6hhcx3deScn5+7e7nU=";
+  };
+
+  dependencies = [
+    cocotb
+    cocotb-bus
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "AXI interface modules for Cocotb";
+    homepage = "https://github.com/alexforencich/cocotbext-axi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ oskarwires ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6621a620c11e..66f1c8bbd296 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2818,6 +2818,10 @@ self: super: with self; {
 
   cocotb-bus = callPackage ../development/python-modules/cocotb-bus { };
 
+  cocotbext-axi = callPackage ../development/python-modules/cocotbext-axi {
+    inherit (self) cocotb cocotb-bus;
+  };
+
   codepy = callPackage ../development/python-modules/codepy { };
 
   coffea = callPackage ../development/python-modules/coffea { };
