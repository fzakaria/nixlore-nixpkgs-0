From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.openepub: init at 0.0.9
Date: Sun, 29 Mar 2026 20:49:39 +0000
Message-ID: <504804.patch.9d2303994bd5@nixpkgs.nixlore.dev>
In-Reply-To: <504804@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804/commits/9d2303994bd5241081d832da64d19564faa29055
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Python library to interact with EPUB files.
---
 .../python-modules/openepub/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/openepub/default.nix

diff --git a/pkgs/development/python-modules/openepub/default.nix b/pkgs/development/python-modules/openepub/default.nix
new file mode 100644
index 000000000000..38135774ee99
--- /dev/null
+++ b/pkgs/development/python-modules/openepub/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  beautifulsoup4,
+  xmltodict,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openepub";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sakolkar";
+    repo = "openepub";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rk9tM2cC78O9icFpVu5ZH5RI4sbZXWlYOGWOSvwqhDU=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  # Upstream caps xmltodict at <1; only xmltodict.parse() is used and its
+  # signature is unchanged in 1.x.
+  pythonRelaxDeps = [ "xmltodict" ];
+
+  dependencies = [
+    beautifulsoup4
+    xmltodict
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # These tests read the EPUB fixtures test/mock/tödliche_lektion.epub and
+  # test/mock/philosophers_stone.epub, which are copyrighted books that
+  # upstream does not redistribute in the repository.
+  disabledTests = [
+    "test_epub_get_text"
+    "test_epub_get_text_2"
+    "test_open_epub_from_stream"
+    "test_open_get_epub_obj_valid_path"
+  ];
+
+  pythonImportsCheck = [ "openepub" ];
+
+  meta = {
+    homepage = "https://github.com/sakolkar/openepub";
+    changelog = "https://github.com/sakolkar/openepub/releases/tag/${finalAttrs.src.tag}";
+    description = "Python library to interact with EPUB files";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.imalison ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f19c51b2776e..5224eda2e7d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12254,6 +12254,8 @@ self: super: with self; {
 
   opendal = callPackage ../development/python-modules/opendal { };
 
+  openepub = callPackage ../development/python-modules/openepub { };
+
   openerz-api = callPackage ../development/python-modules/openerz-api { };
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
