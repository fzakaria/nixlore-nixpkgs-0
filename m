From: "Ryan Grant" <grantrm@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gpiodevice: init at 0.0.4
Date: Fri, 23 Jan 2026 05:07:36 +0000
Message-ID: <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
In-Reply-To: <482926@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926/commits/e0c1a77f1fc1878bd044225431bffa09a4860123
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpiodevice/default.nix     | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/gpiodevice/default.nix

diff --git a/pkgs/development/python-modules/gpiodevice/default.nix b/pkgs/development/python-modules/gpiodevice/default.nix
new file mode 100644
index 000000000000..8f29837fb3e8
--- /dev/null
+++ b/pkgs/development/python-modules/gpiodevice/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  pytestCheckHook,
+  fetchFromGitHub,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  libgpiod,
+  mock,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "gpiodevice";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pimoroni";
+    repo = "gpiodevice-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1vZHRCHUmG+t0TYxYzc2qwElKrcLa0WmQ+FI5GTN1A8=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+  ];
+
+  dependencies = [
+    libgpiod
+  ];
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "gpiodevice" ];
+
+  # The build explicitly copies over these docs files, which cause collisions with other pimoroni repos.
+  # Preserve the files (especially license), but move elsewhere.
+  postInstall = ''
+    mkdir -p $out/share/doc/${finalAttrs.pname}
+    mkdir -p $out/share/licenses/${finalAttrs.pname}
+
+    mv "$out/${python.sitePackages}/LICENSE" $out/share/licenses/${finalAttrs.pname}
+    mv "$out/${python.sitePackages}/README.md" $out/share/doc/${finalAttrs.pname}/
+    mv "$out/${python.sitePackages}/CHANGELOG.md" $out/share/doc/${finalAttrs.pname}/
+  '';
+
+  meta = {
+    description = "Helper library for working with Linux gpiochip devices";
+    homepage = "https://github.com/pimoroni/gpiodevice-python";
+    changelog = "https://github.com/pimoroni/gpiodevice-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theconcierge ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ed705affa04..30976848f3e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6478,6 +6478,8 @@ self: super: with self; {
 
   gpib-ctypes = callPackage ../development/python-modules/gpib-ctypes { };
 
+  gpiodevice = callPackage ../development/python-modules/gpiodevice { };
+
   gpiozero = callPackage ../development/python-modules/gpiozero { };
 
   gprof2dot = callPackage ../development/python-modules/gprof2dot { inherit (pkgs) graphviz; };
