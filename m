From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.itkwasm-downsample-wasi: init at 1.8.1
Date: Mon, 04 May 2026 10:38:07 +0000
Message-ID: <516443.patch.10774551da53@nixpkgs.nixlore.dev>
In-Reply-To: <516443@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443/commits/10774551da531d6927138b020407d2e7fceb1b28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipelines for downsampling images

https://pypi.org/project/itkwasm-downsample-wasi
---
 .../itkwasm-downsample-wasi/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix

diff --git a/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix b/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix
new file mode 100644
index 000000000000..71b72fdf8a28
--- /dev/null
+++ b/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-vcs,
+  hatchling,
+  importlib-resources,
+  itkwasm,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "itkwasm-downsample-wasi";
+  version = "1.8.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "itkwasm_downsample_wasi";
+    inherit (finalAttrs) version;
+    hash = "sha256-OykKkZRlRGDw+SsK69z6dqh6LY7eUlyHGdZwmkKsMKQ=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
+  dependencies = [
+    importlib-resources
+    itkwasm
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  pythonImportsCheck = [ "itkwasm_downsample_wasi" ];
+
+  meta = {
+    description = "Pipelines for downsampling images";
+    homepage = "https://pypi.org/project/itkwasm-downsample-wasi";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ab96896d06f..78cbfb0d9b4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7803,6 +7803,8 @@ self: super: with self; {
 
   itkwasm = callPackage ../development/python-modules/itkwasm { };
 
+  itkwasm-downsample-wasi = callPackage ../development/python-modules/itkwasm-downsample-wasi { };
+
   itsdangerous = callPackage ../development/python-modules/itsdangerous { };
 
   itunespy = callPackage ../development/python-modules/itunespy { };
