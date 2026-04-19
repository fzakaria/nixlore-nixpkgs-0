From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3.pkgs.rgbxy: init at 0.5-unstable-2025-12-16
Date: Sun, 19 Apr 2026 12:36:10 +0000
Message-ID: <511378.patch.dd44e5502893@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/dd44e5502893b375728629c110eb0716e549298b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rgbxy/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/rgbxy/default.nix

diff --git a/pkgs/development/python-modules/rgbxy/default.nix b/pkgs/development/python-modules/rgbxy/default.nix
new file mode 100644
index 000000000000..df9b072c3ae7
--- /dev/null
+++ b/pkgs/development/python-modules/rgbxy/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rgbxy";
+  # version 0.5 suffix is based upon pypi version not tagged on GitHub, see:
+  # - https://pypi.org/project/rgbxy/
+  # - https://github.com/benknight/hue-python-rgb-converter/tags
+  version = "0.5-unstable-2025-12-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "benknight";
+    repo = "hue-python-rgb-converter";
+    rev = "22a09c3c7d395b6e7b91b5f82944ccf1a7e9e47a";
+    hash = "sha256-J14vg/kDF1TuLt6kTNHN/5qxqDHbxkdGkqEAn3V57nU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "rgbxy"
+  ];
+
+  meta = {
+    description = "RGB conversion tool written in Python for Philips Hue";
+    homepage = "https://github.com/benknight/hue-python-rgb-converter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2602606f955b..612ff393b886 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16914,6 +16914,8 @@ self: super: with self; {
 
   rflink = callPackage ../development/python-modules/rflink { };
 
+  rgbxy = callPackage ../development/python-modules/rgbxy { };
+
   rgpio = toPythonModule (
     pkgs.lgpio.override {
       inherit buildPythonPackage;
