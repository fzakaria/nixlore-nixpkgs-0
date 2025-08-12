From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages: add matscipy (build failing)
Date: Tue, 12 Aug 2025 19:58:26 +0000
Message-ID: <433184.patch.dd91581412ed@nixpkgs.nixlore.dev>
In-Reply-To: <433184@nixpkgs.nixlore.dev>
References: <433184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433184/commits/dd91581412ed53e151f25262cf05194d21e5c6e7
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matscipy/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/matscipy/default.nix

diff --git a/pkgs/development/python-modules/matscipy/default.nix b/pkgs/development/python-modules/matscipy/default.nix
new file mode 100644
index 000000000000..2b94b365aaab
--- /dev/null
+++ b/pkgs/development/python-modules/matscipy/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "matscipy";
+  version = "1.1.1";
+  pyproject = true;
+
+  build-system = [
+    meson
+    meson-python
+    ninja
+    cython
+    numpy
+  ];
+
+  src = fetchFromGitHub {
+    owner = "libAtoms";
+    repo = "matscipy";
+    tag = "v${version}";
+    hash = "sha256-mVN+9PTwEMD24KV3Eyp0Jq4vgA1Zs+jThdEbVcfs6pw=";
+  };
+
+  dependencies = with pkgs.python312Packages; [
+    numpy #>=1.16.0, <2.0.0
+    scipy #>+1.2.3
+    ase #>=3.23.0
+    packaging
+  ];
+
+  meta = {
+    description = "Generic Python Materials Science tools";
+    homepage = "https://github.com/libAtoms/matscipy";
+    changelog = "https://github.com/libAtoms/matscipy/releases/tag/v${version}";
+    license = with lib.licenses; [ lgpl21Only ];
+    maintainers = with lib.maintainers; [ sh4k0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..051c8b6f4526 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8939,6 +8939,8 @@ self: super: with self; {
 
   matrix-nio = callPackage ../development/python-modules/matrix-nio { };
 
+  matscipy = callPackage ../development/python-modules/matscipy { };
+
   mattermostdriver = callPackage ../development/python-modules/mattermostdriver { };
 
   maubot = callPackage ../tools/networking/maubot { };
