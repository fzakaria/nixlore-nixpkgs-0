From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mtranslate: init at 1.8
Date: Mon, 16 Nov 2026 18:01:26 +0000
Message-ID: <589111.patch.9e2ab2afc677@nixpkgs.nixlore.dev>
In-Reply-To: <589111@nixpkgs.nixlore.dev>
References: <589111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589111/commits/9e2ab2afc6776ab2c0b1a6b000f7d94ca2cdfe62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to interact with the API for Google translate

https://github.com/mouuff/mtranslate
---
 .../python-modules/mtranslate/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/mtranslate/default.nix

diff --git a/pkgs/development/python-modules/mtranslate/default.nix b/pkgs/development/python-modules/mtranslate/default.nix
new file mode 100644
index 000000000000..236de11d6002
--- /dev/null
+++ b/pkgs/development/python-modules/mtranslate/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mtranslate";
+  version = "1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mouuff";
+    repo = "mtranslate";
+    tag = finalAttrs.version;
+    hash = "sha256-vzY//hIVZEZtNoJku+atKKIMmr/0CQVmfbg2AN5KKyY=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "mtranslate" ];
+
+  # Module has no unit tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Module to interact with the API for Google translate";
+    homepage = "https://github.com/mouuff/mtranslate";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f1fb30a009f..5056faacf8ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11497,6 +11497,8 @@ self: super: with self; {
 
   mtcnn = callPackage ../development/python-modules/mtcnn { };
 
+  mtranslate = callPackage ../development/python-modules/mtranslate { };
+
   mujoco = callPackage ../development/python-modules/mujoco { };
 
   mujoco-core = callPackage ../development/python-modules/mujoco-core { inherit (pkgs) mujoco; };
