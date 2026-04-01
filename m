From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] kiauto: init at 2.3.5
Date: Wed, 01 Apr 2026 23:35:47 +0000
Message-ID: <505852.patch.381c2d9d1fc0@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/381c2d9d1fc04a8b591e61d0b56b7b4f162d8481
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kiauto/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/kiauto/default.nix

diff --git a/pkgs/development/python-modules/kiauto/default.nix b/pkgs/development/python-modules/kiauto/default.nix
new file mode 100644
index 000000000000..a4614bbd0185
--- /dev/null
+++ b/pkgs/development/python-modules/kiauto/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  xvfbwrapper,
+  psutil,
+  kicad9Pkg,
+  kicad9,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kiauto";
+  version = "2.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "KiAuto";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iK1IlzZ29sDnxHY0gHbTr/HdADXYJWzGx33GsjUa0tE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    xvfbwrapper
+    psutil
+    kicad9Pkg
+    kicad9
+  ];
+
+  postPatch = ''
+    substituteInPlace kiauto/misc.py \
+      --replace-fail "KICAD_SHARE = '/usr/share/kicad/'" "KICAD_SHARE = '${kicad9Pkg}'"
+  '';
+
+  pythonImportsCheck = [ "kiauto" ];
+
+  meta = {
+    description = "Automation scripts for KiCad";
+    homepage = "https://github.com/INTI-CMNB/KiAuto";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ scd31 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 636237c7ad55..4596966d7ed7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8291,6 +8291,10 @@ self: super: with self; {
 
   khanaa = callPackage ../development/python-modules/khanaa { };
 
+  kiauto = callPackage ../development/python-modules/kiauto {
+    kicad9Pkg = pkgs.kicad9;
+  };
+
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
 
   kicad-python = callPackage ../development/python-modules/kicad-python { };
