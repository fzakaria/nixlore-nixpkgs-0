From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fileseq: init at 3.4.1
Date: Wed, 18 Nov 2026 11:04:41 +0000
Message-ID: <589884.patch.366cf90e0ecb@nixpkgs.nixlore.dev>
In-Reply-To: <589884@nixpkgs.nixlore.dev>
References: <589884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589884/commits/366cf90e0ecb5d8f234b6d34f2dfe5b2dbe5ca0c
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4d3b2bc7ca65c99f5a07c14b2173fc6a92ac437)
---
 .../python-modules/fileseq/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/fileseq/default.nix

diff --git a/pkgs/development/python-modules/fileseq/default.nix b/pkgs/development/python-modules/fileseq/default.nix
new file mode 100644
index 000000000000..7c0c1d58116e
--- /dev/null
+++ b/pkgs/development/python-modules/fileseq/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fileseq";
+  version = "3.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justinfx";
+    repo = "fileseq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dAyN5agv2ON6TkiD4Llth2aYFS9IubOIa49cRJOKKno=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "fileseq" ];
+
+  meta = {
+    description = "Python library for parsing frame ranges";
+    homepage = "https://github.com/justinfx/fileseq";
+    changelog = "https://github.com/justinfx/fileseq/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [ aaronwuerth ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a558bf63f1df..bd486e57ad85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5595,6 +5595,8 @@ self: super: with self; {
 
   files-to-prompt = callPackage ../development/python-modules/files-to-prompt { };
 
+  fileseq = callPackage ../development/python-modules/fileseq { };
+
   filetype = callPackage ../development/python-modules/filetype { };
 
   filterpy = callPackage ../development/python-modules/filterpy { };
