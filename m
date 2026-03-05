From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] uefi-firmware-parser: make available as python package
Date: Thu, 05 Mar 2026 12:05:49 +0000
Message-ID: <496866.patch.85bc78d03abc@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/85bc78d03abcb1411c202872a683c5aa39bfe62d
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ue/uefi-firmware-parser/package.nix       | 39 +------------------
 .../uefi-firmware-parser/default.nix          | 37 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 40 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/python-modules/uefi-firmware-parser/default.nix

diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
index f8a80b53a406..70df43486d3f 100644
--- a/pkgs/by-name/ue/uefi-firmware-parser/package.nix
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -1,38 +1 @@
-{
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "uefi-firmware-parser";
-  version = "1.13";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "theopolis";
-    repo = "uefi-firmware-parser";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JPNur7Ipi+Ite9B7lqDm7h7iYUga8D+l18J2knCWZpk=";
-  };
-
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
-
-  pythonRemoveDeps = [ "future" ];
-
-  pythonImportsCheck = [ "uefi_firmware" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
-    homepage = "https://github.com/theopolis/uefi-firmware-parser";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "uefi-firmware-parser";
-  };
-})
+{ python3Packages }: with python3Packages; toPythonApplication uefi-firmware-parser
diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
new file mode 100644
index 000000000000..a1f32de22bb8
--- /dev/null
+++ b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
@@ -0,0 +1,37 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "uefi-firmware-parser";
+  version = "1.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theopolis";
+    repo = "uefi-firmware-parser";
+    tag = "v${version}";
+    hash = "sha256-Yiw9idmvSpx4CcVrXHznR8vK/xl7DTL+L7k4Nvql2B8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonRemoveDeps = [ "future" ];
+
+  pythonImportsCheck = [ "uefi_firmware" ];
+
+  meta = {
+    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
+    homepage = "https://github.com/theopolis/uefi-firmware-parser";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "uefi-firmware-parser";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f996358290f..150200eb647a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20236,6 +20236,8 @@ self: super: with self; {
     inherit (pkgs) libx11 libxext;
   };
 
+  uefi-firmware-parser = callPackage ../development/python-modules/uefi-firmware-parser { };
+
   ufal-chu-liu-edmonds = callPackage ../development/python-modules/ufal-chu-liu-edmonds { };
 
   ufmt = callPackage ../development/python-modules/ufmt { };
