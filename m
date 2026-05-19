From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP: python3Packages.kiauto: init at 2.3.7
Date: Tue, 19 May 2026 05:48:21 +0000
Message-ID: <521824.patch.c87aaa98c448@nixpkgs.nixlore.dev>
In-Reply-To: <521824@nixpkgs.nixlore.dev>
References: <521824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521824/commits/c87aaa98c448d4565fcab6cdc4c6bed2c5d14509
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kiauto/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/kiauto/default.nix

diff --git a/pkgs/development/python-modules/kiauto/default.nix b/pkgs/development/python-modules/kiauto/default.nix
new file mode 100644
index 000000000000..dffb4ca455d4
--- /dev/null
+++ b/pkgs/development/python-modules/kiauto/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  xvfbwrapper,
+  psutil,
+
+  kicadFull,
+  kicad,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "kiauto";
+  version = "2.3.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "KiAuto";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6USOb5iKjVKF6SOMVe5/TJoZHAUylCG0i5OjX88vZyU=";
+  };
+
+  postPatch = ''
+    substituteInPlace kiauto/misc.py \
+      --replace-fail "KICAD_SHARE = '/usr/share/kicad/'" "KICAD_SHARE = '${kicadFull}'"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    xvfbwrapper
+    psutil
+    kicad
+  ];
+
+  pythonImportsCheck = [ "kiauto" ];
+
+  meta = {
+    description = "KiCad automation scripts library";
+    homepage = "https://github.com/INTI-CMNB/KiAuto";
+    changelog = "https://github.com/INTI-CMNB/KiAuto/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75a1ff10b2df..ad3211e2e773 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8393,6 +8393,10 @@ self: super: with self; {
 
   khanaa = callPackage ../development/python-modules/khanaa { };
 
+  kiauto = callPackage ../development/python-modules/kiauto {
+    kicadFull = pkgs.kicad;
+  };
+
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
 
   kicad-python = callPackage ../development/python-modules/kicad-python { };
