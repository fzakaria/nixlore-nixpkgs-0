From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.emerge-aasds: init at 0.4.0
Date: Tue, 17 Nov 2026 11:13:49 +0000
Message-ID: <589464.patch.4c6194dae8a8@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/4c6194dae8a8016a7e8508ed65961158e285d4b0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/emerge-aasds/default.nix   | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/emerge-aasds/default.nix

diff --git a/pkgs/development/python-modules/emerge-aasds/default.nix b/pkgs/development/python-modules/emerge-aasds/default.nix
new file mode 100644
index 000000000000..76992dd22e56
--- /dev/null
+++ b/pkgs/development/python-modules/emerge-aasds/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  writableTmpDirAsHomeHook,
+  numpy,
+  scipy,
+  pytestCheckHook,
+  apple-sdk_26,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "emerge-aasds";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FennisRobert";
+    repo = "emerge-aasds";
+    rev = "b767d167ae0c7995463960faf72d0aba2abc45bf";
+    hash = "sha256-Iw0+1ug2/UW+p0BRuSmpfac570sXn8fIZCtiDuG40Jw=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/emerge_aasds/_build_wrapper.py \
+      --replace-fail 'ARCHS = ("arm64", "x86_64")' 'ARCHS = ("${stdenv.hostPlatform.darwinArch}",)'
+    substituteInPlace setup.py \
+      --replace-fail 'universal2' '${stdenv.hostPlatform.darwinArch}'
+  '';
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    apple-sdk_26
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "emerge_aasds"
+  ];
+
+  meta = {
+    description = "Python interface for Apple Accelerate Sparse Direct Solver";
+    homepage = "https://github.com/FennisRobert/emerge-aasds";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aeec3666a548..6c9d8512817a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5631,6 +5631,8 @@ self: super: with self; {
 
   emerge = callPackage ../development/python-modules/emerge { };
 
+  emerge-aasds = callPackage ../development/python-modules/emerge-aasds { };
+
   emmiai-noether = callPackage ../development/python-modules/emmiai-noether { };
 
   emoji = callPackage ../development/python-modules/emoji { };
