From: "Jannik" <jannik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pyosmocom: init at 0.0.12
Date: Mon, 26 Oct 2026 07:33:00 +0000
Message-ID: <579111.patch.6a64a83b55d6@nixpkgs.nixlore.dev>
In-Reply-To: <579111@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111/commits/6a64a83b55d654c09d30faaac215888a338744e0
X-GitHub-Login: jeyemwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyosmocom/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyosmocom/default.nix

diff --git a/pkgs/development/python-modules/pyosmocom/default.nix b/pkgs/development/python-modules/pyosmocom/default.nix
new file mode 100644
index 000000000000..b2147f248039
--- /dev/null
+++ b/pkgs/development/python-modules/pyosmocom/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  nix-update-script,
+
+  setuptools,
+  pytestCheckHook,
+
+  construct,
+  gsm0338,
+}:
+
+buildPythonPackage rec {
+  pname = "pyosmocom";
+  version = "0.0.12";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "gitea.osmocom.org";
+    owner = "osmocom";
+    repo = "pyosmocom";
+    rev = version;
+    hash = "sha256-9PRDUUjLSNloFLJBWNhH/yDZUNwFUGFb+Ayy6RDl/hI=";
+    # 404 not found: https://gitea.osmocom.org/osmocom/pyosmocom/archive/refs/tags/0.0.12.tar.gz
+    forceFetchGit = true;
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    construct
+    gsm0338
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "osmocom.utils"
+    "osmocom.construct"
+    "osmocom.tlv"
+    "osmocom.gsmtap"
+    "osmocom.gsup"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python osmocom core libraries";
+    homepage = "https://gitea.osmocom.org/osmocom/pyosmocom";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ jeyemwey ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b357da42c088..ead198d529d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15951,6 +15951,8 @@ self: super: with self; {
 
   pyosf = callPackage ../development/python-modules/pyosf { };
 
+  pyosmocom = callPackage ../development/python-modules/pyosmocom { };
+
   pyosoenergyapi = callPackage ../development/python-modules/pyosoenergyapi { };
 
   pyotb = callPackage ../development/python-modules/pyotb { };
