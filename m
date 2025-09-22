From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyosmocom: init at 0.0.9
Date: Mon, 22 Sep 2025 12:56:09 +0000
Message-ID: <445219.patch.88b0cfefc173@nixpkgs.nixlore.dev>
In-Reply-To: <445219@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219/commits/88b0cfefc173928bc5e3d715ed3443a4b7f3cc53
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyosmocom/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyosmocom/default.nix

diff --git a/pkgs/development/python-modules/pyosmocom/default.nix b/pkgs/development/python-modules/pyosmocom/default.nix
new file mode 100644
index 000000000000..e38edcbbbf1e
--- /dev/null
+++ b/pkgs/development/python-modules/pyosmocom/default.nix
@@ -0,0 +1,46 @@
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
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "gitea.osmocom.org";
+    owner = "osmocom";
+    repo = "pyosmocom";
+    rev = version;
+    hash = "sha256-RPhJyBqPSzDr9xoeKAPDj/fY1q6gnzvF+7dP7+KAdGw=";
+    # 404 not found: https://gitea.osmocom.org/osmocom/pyosmocom/archive/refs/tags/0.0.9.tar.gz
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
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python osmocom core libraries";
+    homepage = "https://gitea.osmocom.org/osmocom/pyosmocom";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a8500b0412d..2ceb25f28a56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13670,6 +13670,8 @@ self: super: with self; {
 
   pyosmium = callPackage ../development/python-modules/pyosmium { inherit (pkgs) lz4; };
 
+  pyosmocom = callPackage ../development/python-modules/pyosmocom { };
+
   pyosoenergyapi = callPackage ../development/python-modules/pyosoenergyapi { };
 
   pyosohotwaterapi = callPackage ../development/python-modules/pyosohotwaterapi { };
