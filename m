From: "qb114514" <GNUqb114514@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Thu, 22 Jan 2026 14:13:05 +0000
Message-ID: <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
In-Reply-To: <482691@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691/commits/ea904951aab5a6bb6e519068f3129e74419dcb9d
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ufo-extractor/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/ufo-extractor/default.nix

diff --git a/pkgs/development/python-modules/ufo-extractor/default.nix b/pkgs/development/python-modules/ufo-extractor/default.nix
new file mode 100644
index 000000000000..0481b03888b9
--- /dev/null
+++ b/pkgs/development/python-modules/ufo-extractor/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  fonttools,
+  fontfeatures,
+  pytestCheckHook,
+  fetchFromGitHub,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ufo-extractor";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "robotools";
+    repo = "extractor";
+    tag = finalAttrs.version;
+    hash = "sha256-SzNNRC2UxjyypgiM0iIicfemC67D6GW2jszNak8yCSM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    fonttools
+    fontfeatures
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "extractor" ];
+
+  meta = {
+    description = "Tools for extracting data from font binaries into UFO objects";
+    homepage = "https://github.com/robotools/extractor";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/robotools/extractor/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [
+      qb114514
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a470c5d9cb20..0bd8f0b65939 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20010,6 +20010,8 @@ self: super: with self; {
 
   ufmt = callPackage ../development/python-modules/ufmt { };
 
+  ufo-extractor = callPackage ../development/python-modules/ufo-extractor { };
+
   ufo2ft = callPackage ../development/python-modules/ufo2ft { };
 
   ufolib2 = callPackage ../development/python-modules/ufolib2 { };
