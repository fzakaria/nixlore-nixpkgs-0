From: "Ryan Grant" <grantrm@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.inky: init at 2.3.0
Date: Fri, 23 Jan 2026 05:07:37 +0000
Message-ID: <482926.patch.834df9e4742b@nixpkgs.nixlore.dev>
In-Reply-To: <482926@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926/commits/834df9e4742b3de8adb31310ade7a7ad1bc91533
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inky/default.nix           | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/inky/default.nix

diff --git a/pkgs/development/python-modules/inky/default.nix b/pkgs/development/python-modules/inky/default.nix
new file mode 100644
index 000000000000..ee90cb351eb5
--- /dev/null
+++ b/pkgs/development/python-modules/inky/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  pytestCheckHook,
+  fetchFromGitHub,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  hatch-requirements-txt,
+  numpy,
+  pillow,
+  smbus2,
+  spidev,
+  gpiodevice,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "inky";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pimoroni";
+    repo = "inky";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1z2AZr6mlrl1O071iWS+tbWopUEUzLZe/QTmvl2atxQ=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+    hatch-requirements-txt
+  ];
+
+  dependencies = [
+    numpy
+    pillow
+    smbus2
+    spidev
+    gpiodevice
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "inky" ];
+
+  # The build explicitly copies over these docs files, which cause collisions with other pimoroni repos.
+  # Preserve the files (especially license), but move elsewhere.
+  postInstall = ''
+    mkdir -p $out/share/doc/${finalAttrs.pname}
+    mkdir -p $out/share/licenses/${finalAttrs.pname}
+
+    mv "$out/${python.sitePackages}/LICENSE" $out/share/licenses/${finalAttrs.pname}/
+    mv "$out/${python.sitePackages}/README.md" $out/share/doc/${finalAttrs.pname}/
+    mv "$out/${python.sitePackages}/CHANGELOG.md" $out/share/doc/${finalAttrs.pname}/
+  '';
+
+  meta = {
+    description = "Python library for Inky pHAT, Inky wHAT and Inky Impression e-paper displays for Raspberry Pi.";
+    homepage = "https://github.com/pimoroni/inky";
+    changelog = "https://github.com/pimoroni/inky/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theconcierge ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30976848f3e8..afe680b80f5e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7390,6 +7390,8 @@ self: super: with self; {
 
   inkex = callPackage ../development/python-modules/inkex { };
 
+  inky = callPackage ../development/python-modules/inky { };
+
   inline-snapshot = callPackage ../development/python-modules/inline-snapshot { };
 
   inotify = callPackage ../development/python-modules/inotify { };
