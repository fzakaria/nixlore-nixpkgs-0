From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyirishrail: init at 0.0.2
Date: Wed, 20 Aug 2025 04:44:52 +0000
Message-ID: <435171.patch.b91ed9354e1d@nixpkgs.nixlore.dev>
In-Reply-To: <435171@nixpkgs.nixlore.dev>
References: <435171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435171/commits/b91ed9354e1d0d7a85a1c21f209ca9bb0149199b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyirishrail/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyirishrail/default.nix

diff --git a/pkgs/development/python-modules/pyirishrail/default.nix b/pkgs/development/python-modules/pyirishrail/default.nix
new file mode 100644
index 000000000000..493311511528
--- /dev/null
+++ b/pkgs/development/python-modules/pyirishrail/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyirishrail";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ttroy50";
+    repo = "pyirishrail";
+    tag = version;
+    hash = "sha256-NgARqhcXP0lgGpgBRiNtQaSn9JcRNtCcZPljcL7t3Xc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyirishrail" ];
+
+  meta = {
+    description = "Python library to get the real-time transport information (RTPI) from Irish Rail";
+    homepage = "https://github.com/ttroy50/pyirishrail";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2df3ddcf44b..ef320ca34ac0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13096,6 +13096,8 @@ self: super: with self; {
 
   pyiqvia = callPackage ../development/python-modules/pyiqvia { };
 
+  pyirishrail = callPackage ../development/python-modules/pyirishrail { };
+
   pyisbn = callPackage ../development/python-modules/pyisbn { };
 
   pyisemail = callPackage ../development/python-modules/pyisemail { };
