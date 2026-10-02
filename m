From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kiauto: init at 2.3.10
Date: Fri, 02 Oct 2026 11:33:29 +0000
Message-ID: <569413.patch.4b2fee1f808f@nixpkgs.nixlore.dev>
In-Reply-To: <569413@nixpkgs.nixlore.dev>
References: <569413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569413/commits/4b2fee1f808fbebb9f7983d41ece0cec12bc18b9
X-GitHub-Login: scd31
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
index 000000000000..cd39f8d051a1
--- /dev/null
+++ b/pkgs/development/python-modules/kiauto/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  xvfbwrapper,
+  psutil,
+  kicadPkg,
+  kicad,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kiauto";
+  version = "2.3.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "KiAuto";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-neiGVOF6KWjRu15dpKk7SILuVzYsG2n+o/xFaLAXKyY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    xvfbwrapper
+    psutil
+    kicadPkg
+    kicad
+  ];
+
+  postPatch = ''
+    substituteInPlace kiauto/misc.py \
+      --replace "KICAD_SHARE = '/usr/share/kicad/'" "KICAD_SHARE = '${kicadPkg}'"
+  '';
+
+  pythonImportsCheck = [ "kiauto" ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Automation scripts for KiCad";
+    homepage = "https://github.com/INTI-CMNB/KiAuto";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ n3tcat ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b8e2496e56a..981dcd617fe8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9212,6 +9212,10 @@ self: super: with self; {
 
   khanaa = callPackage ../development/python-modules/khanaa { };
 
+  kiauto = callPackage ../development/python-modules/kiauto {
+    kicadPkg = pkgs.kicad;
+  };
+
   kicad = toPythonModule (pkgs.kicad.override { python3 = python; }).src;
 
   kicad-python = callPackage ../development/python-modules/kicad-python { };
