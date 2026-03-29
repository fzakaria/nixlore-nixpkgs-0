From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.natto-py: init at 1.0.1
Date: Sun, 29 Mar 2026 20:49:38 +0000
Message-ID: <504804.patch.914a01ab1278@nixpkgs.nixlore.dev>
In-Reply-To: <504804@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804/commits/914a01ab1278e31028780da5a058bc41828aa4ac
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

natto-py is a Python binding to MeCab, the Japanese part-of-speech and
morphological analyzer.

The library locates MeCab at run time by shelling out to `mecab -D` and
`mecab-config --libs-only-L`, neither of which is on PATH for importers,
so both invocations are patched to point at the mecab in the store.
---
 .../python-modules/natto-py/default.nix       | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/natto-py/default.nix

diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
new file mode 100644
index 000000000000..15f5f31dedae
--- /dev/null
+++ b/pkgs/development/python-modules/natto-py/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  mecab,
+  unittestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "natto-py";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "buruzaemon";
+    repo = "natto-py";
+    tag = finalAttrs.version;
+    hash = "sha256-G7IYv5MNVfsTcTKQIMRAP9apTrMUo9+JnM3OWcV35X8=";
+  };
+
+  # natto-py discovers MeCab at run time by shelling out to `mecab -D` for the
+  # system dictionary's charset and to `mecab-config --libs-only-L` for the
+  # directory containing libmecab. Neither command is on PATH for importers of
+  # this library, so hardcode both. The MECAB_CHARSET and MECAB_PATH
+  # environment variables are still consulted first, so users can point
+  # natto-py at a different MeCab installation.
+  postPatch = ''
+    substituteInPlace natto/environment.py \
+      --replace-fail "['mecab', '-D']" "['${lib.getExe' mecab "mecab"}', '-D']" \
+      --replace-fail "['mecab-config', '--libs-only-L']" "['${lib.getExe' mecab "mecab-config"}', '--libs-only-L']"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+    # The test suite shells out to a bare `mecab` for `-v`, `-D` and `-P`, and
+    # to `mecab-config`, so it needs them on PATH even though the library
+    # itself no longer looks them up there.
+    mecab
+    pyyaml
+  ];
+
+  # tests/__init__.py refuses to run unless both variables are set; it does not
+  # use the autodetection patched above.
+  preCheck = ''
+    export MECAB_PATH="${lib.getLib mecab}/lib/libmecab${stdenv.hostPlatform.extensions.sharedLibrary}"
+    export MECAB_CHARSET="utf8"
+  '';
+
+  pythonImportsCheck = [ "natto" ];
+
+  meta = {
+    homepage = "https://github.com/buruzaemon/natto-py";
+    changelog = "https://raw.githubusercontent.com/buruzaemon/natto-py/${finalAttrs.src.tag}/CHANGELOG";
+    description = "Python binding to MeCab, the Japanese part-of-speech and morphological analyzer";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.imalison ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23139cad77a1..f19c51b2776e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11475,6 +11475,8 @@ self: super: with self; {
 
   natsort = callPackage ../development/python-modules/natsort { };
 
+  natto-py = callPackage ../development/python-modules/natto-py { };
+
   natural = callPackage ../development/python-modules/natural { };
 
   naturalsort = callPackage ../development/python-modules/naturalsort { };
