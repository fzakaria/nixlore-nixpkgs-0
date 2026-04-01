From: "Niclas Metschke" <niclas.metschke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psptool: init at 3.7
Date: Wed, 01 Apr 2026 16:07:37 +0000
Message-ID: <505730.patch.6b41dc3b1da9@nixpkgs.nixlore.dev>
In-Reply-To: <505730@nixpkgs.nixlore.dev>
References: <505730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505730/commits/6b41dc3b1da9b9dbb50a8159d742f754ca5bd6e2
X-GitHub-Login: nmetschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psptool/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/psptool/default.nix

diff --git a/pkgs/development/python-modules/psptool/default.nix b/pkgs/development/python-modules/psptool/default.nix
new file mode 100644
index 000000000000..fd41245d1418
--- /dev/null
+++ b/pkgs/development/python-modules/psptool/default.nix
@@ -0,0 +1,61 @@
+{
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  lib,
+  prettytable,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "psptool";
+  version = "3.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PSPReverse";
+    repo = "PSPTool";
+    tag = finalAttrs.version;
+    hash = "sha256-S5pBgaHlepyq0xqwO+LSBqbihN9DSnyxEhrkPaL4BDE=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    cryptography
+    prettytable
+  ];
+
+  pythonImportChecks = [ "psptool.PSPTool" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  # needed for cli test
+  preCheck = ''
+    export PATH="$PATH:$out/bin"
+  '';
+
+  disabledTestPaths = [
+    # the integration test require ROM files from a private submodule
+    "tests/integration"
+  ];
+
+  meta = {
+    description = "PSPTool is a tool for dealing with AMD binary blobs";
+    homepage = "https://github.com/PSPReverse/PSPTool";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "psptool";
+    maintainers = with lib.maintainers; [
+      nmetschke
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e66595ce3ad..6120bde13f9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13236,6 +13236,8 @@ self: super: with self; {
 
   psnawp = callPackage ../development/python-modules/psnawp { };
 
+  psptool = callPackage ../development/python-modules/psptool { };
+
   psrpcore = callPackage ../development/python-modules/psrpcore { };
 
   psutil = callPackage ../development/python-modules/psutil { };
