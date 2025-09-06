From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-powershell: init at 0.5.0
Date: Sat, 06 Sep 2025 07:06:33 +0000
Message-ID: <440603.patch.f3931fd12bde@nixpkgs.nixlore.dev>
In-Reply-To: <440603@nixpkgs.nixlore.dev>
References: <440603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440603/commits/f3931fd12bded80387f1d625dc5ea9fbd38a14c2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-powershell/default.nix             | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-powershell/default.nix

diff --git a/pkgs/development/python-modules/colcon-powershell/default.nix b/pkgs/development/python-modules/colcon-powershell/default.nix
new file mode 100644
index 000000000000..31e58bb3360e
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-powershell/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  colcon,
+  setuptools,
+  pytestCheckHook,
+  pytest-cov-stub,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-powershell";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-powershell";
+    tag = finalAttrs.version;
+    hash = "sha256-QABGwVslQNw89/fxXC3dmo7MJld5Nf24feUOaHZJDF4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    "flake8"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_powershell"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/colcon/colcon-powershell/releases/tag/${finalAttrs.src.tag}";
+    description = "Extension for colcon-core to provide PowerShell scripts";
+    downloadPage = "https://github.com/colcon/colcon-powershell";
+    homepage = "http://colcon.readthedocs.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..7108ffbbc9a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3511,6 +3511,8 @@ self: super: with self; {
 
   colcon-pkg-config = callPackage ../development/python-modules/colcon-pkg-config { };
 
+  colcon-powershell = callPackage ../development/python-modules/colcon-powershell { };
+
   colcon-python-setup-py = callPackage ../development/python-modules/colcon-python-setup-py { };
 
   colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
