From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.protobuf-py-ext: init at 0.1.1
Date: Wed, 02 Sep 2026 23:15:43 +0000
Message-ID: <559318.patch.296c3e907a6d@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/296c3e907a6db9884349561c5f3df6ac2ca447c5
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native codec accelerator for protobuf-py, which declares it as a dependency
on every platform nixpkgs builds for. protobuf-py silently falls back to a
pure Python codec when it is missing, so packaging it keeps nixpkgs on the
same path as upstream's wheels.

Fetched from PyPI because upstream has no tag for this release.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../protobuf-py-ext/default.nix               | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/protobuf-py-ext/default.nix

diff --git a/pkgs/development/python-modules/protobuf-py-ext/default.nix b/pkgs/development/python-modules/protobuf-py-ext/default.nix
new file mode 100644
index 000000000000..1dff2edb46f0
--- /dev/null
+++ b/pkgs/development/python-modules/protobuf-py-ext/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "protobuf-py-ext";
+  version = "0.1.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # No tag on GitHub for this release: bufbuild/protobuf-py's only tag is v0.2.0.
+  # This has to stay in lockstep with protobuf-py, which is held at 0.1.1.
+  src = fetchPypi {
+    pname = "protobuf_py_ext";
+    inherit (finalAttrs) version;
+    hash = "sha256-6Fv9/bPtUGNNuMzHQp3ZKGUgEJSJxzVGOXGkGHB7T+8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-oC9LPNUDVigOVqTHm3bRZlK0ToEHKlEpCtBRxqViFtg=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [ "protobuf_ext" ];
+
+  # The test suite lives in the protobuf-py repository and covers this extension
+  # only through protobuf-py's own tests, which the sdist does not ship.
+  # pythonImportsCheck confirms the extension loads for this interpreter, which
+  # is what packaging can get wrong.
+  doCheck = false;
+
+  meta = {
+    description = "Native accelerator for the protobuf-py runtime";
+    homepage = "https://github.com/bufbuild/protobuf-py";
+    # The sdist declares no license; the source repository is Apache-2.0.
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mishushakov ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e5987eb32d7..97fd505567bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13972,6 +13972,8 @@ self: super: with self; {
   # If a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version.
   protobuf = protobuf7;
 
+  protobuf-py-ext = callPackage ../development/python-modules/protobuf-py-ext { };
+
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
 
   # Protobuf 4.x
