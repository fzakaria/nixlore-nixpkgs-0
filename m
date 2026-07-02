From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/39] python3Packages.chardet_5: init at 5.2.0
Date: Thu, 02 Jul 2026 11:06:59 +0000
Message-ID: <537770.patch.8dd46a9af8e0@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/8dd46a9af8e054f0cc279ed38e445392557acc4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for Pretix, because otherwise tests have weird ass failures.
---
 pkgs/development/python-modules/chardet/5.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/chardet/5.nix

diff --git a/pkgs/development/python-modules/chardet/5.nix b/pkgs/development/python-modules/chardet/5.nix
new file mode 100644
index 000000000000..50959e4753fd
--- /dev/null
+++ b/pkgs/development/python-modules/chardet/5.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hypothesis,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "chardet";
+  version = "5.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Gztv9HmoxBS8P6LAhSmVaVxKAm3NbQYzst0JLKOcHPc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # flaky; https://github.com/chardet/chardet/issues/256
+    "test_detect_all_and_detect_one_should_agree"
+  ];
+
+  pythonImportsCheck = [ "chardet" ];
+
+  meta = {
+    changelog = "https://github.com/chardet/chardet/releases/tag/${finalAttrs.version}";
+    description = "Universal encoding detector";
+    mainProgram = "chardetect";
+    homepage = "https://github.com/chardet/chardet";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 623c83d48724..0f47434af46d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2785,6 +2785,8 @@ self: super: with self; {
 
   chardet = callPackage ../development/python-modules/chardet { };
 
+  chardet_5 = callPackage ../development/python-modules/chardet/5.nix { };
+
   charset-normalizer = callPackage ../development/python-modules/charset-normalizer { };
 
   chat-downloader = callPackage ../development/python-modules/chat-downloader { };
