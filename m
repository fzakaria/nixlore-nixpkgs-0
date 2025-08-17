From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopenjtalk: expose at version 0-unstable-2025-04-23
Date: Sun, 17 Aug 2025 21:29:49 +0000
Message-ID: <434559.patch.ad92dfac9d98@nixpkgs.nixlore.dev>
In-Reply-To: <434559@nixpkgs.nixlore.dev>
References: <434559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434559/commits/ad92dfac9d98c4a0b1accf18b29d75a5d4133914
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyopenjtalk was already packaged in 'passthru' of voicevox-engine.
I wanted make pyopenjtalk available to 'misaki', which needs it to
enable japanese text to speech. My final goal is to enable the japanese language for the text to speech library 'kokoro'.
---
 pkgs/by-name/vo/voicevox-engine/package.nix   | 11 ++--
 .../vo/voicevox-engine/pyopenjtalk.nix        | 66 -------------------
 .../python-modules/pyopenjtalk/default.nix    | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 73 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/vo/voicevox-engine/pyopenjtalk.nix
 create mode 100644 pkgs/development/python-modules/pyopenjtalk/default.nix

diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
index 9bf523418e67..bdf9e248a1c3 100644
--- a/pkgs/by-name/vo/voicevox-engine/package.nix
+++ b/pkgs/by-name/vo/voicevox-engine/package.nix
@@ -26,15 +26,13 @@ python3Packages.buildPythonApplication rec {
     hatchling
   ];
 
-  dependencies = [
-    passthru.pyopenjtalk
-  ]
-  ++ (with python3Packages; [
+  dependencies = with python3Packages; [
     fastapi
     jinja2
     kanalizer
     numpy
     platformdirs
+    pyopenjtalk
     pydantic
     python-multipart
     pyworld
@@ -45,7 +43,7 @@ python3Packages.buildPythonApplication rec {
     soxr
     starlette
     uvicorn
-  ]);
+  ];
 
   pythonRemoveDeps = [
     # upstream wants fastapi-slim, but we provide fastapi instead
@@ -101,7 +99,8 @@ python3Packages.buildPythonApplication rec {
       hash = "sha256-4D9b5MjJQq+oCqSv8t7CILgFcotbNBH3m2F/up12pPE=";
     };
 
-    pyopenjtalk = python3Packages.callPackage ./pyopenjtalk.nix { };
+    # todo add a deprecation notice
+    pyopenjtalk = python3Packages.pyopenjtalk;
   };
 
   meta = {
diff --git a/pkgs/by-name/vo/voicevox-engine/pyopenjtalk.nix b/pkgs/by-name/vo/voicevox-engine/pyopenjtalk.nix
deleted file mode 100644
index d45f97dd39a3..000000000000
--- a/pkgs/by-name/vo/voicevox-engine/pyopenjtalk.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  python,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchzip,
-
-  setuptools,
-  setuptools-scm,
-  cython,
-  cmake,
-  numpy,
-  oldest-supported-numpy,
-  tqdm,
-}:
-
-let
-  dic-dirname = "open_jtalk_dic_utf_8-1.11";
-  dic-src = fetchzip {
-    url = "https://github.com/r9y9/open_jtalk/releases/download/v1.11.1/${dic-dirname}.tar.gz";
-    hash = "sha256-+6cHKujNEzmJbpN9Uan6kZKsPdwxRRzT3ZazDnCNi3s=";
-  };
-in
-buildPythonPackage {
-  pname = "pyopenjtalk";
-  version = "0-unstable-2025-04-23";
-  pyproject = true;
-
-  # needed because setuptools-scm doesn't like the 0-unstable format
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.1";
-
-  src = fetchFromGitHub {
-    owner = "VOICEVOX";
-    repo = "pyopenjtalk";
-    rev = "74703b034dd90a1f199f49bb70bf3b66b1728a86";
-    hash = "sha256-UUUYoVEqENKux5N7ucbjcnrZ2+ewwxwP8S0WksaJEAQ=";
-    fetchSubmodules = true;
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-    cython
-    cmake
-    numpy
-    oldest-supported-numpy
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  dependencies = [
-    numpy
-    tqdm
-  ];
-
-  postInstall = ''
-    ln -s ${dic-src} $out/${python.sitePackages}/pyopenjtalk/${dic-dirname}
-  '';
-
-  meta = {
-    description = "VOICEVOX's fork of the pyopenjtalk text-to-speech library";
-    homepage = "https://github.com/VOICEVOX/pyopenjtalk";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tomasajt ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyopenjtalk/default.nix b/pkgs/development/python-modules/pyopenjtalk/default.nix
new file mode 100644
index 000000000000..d45f97dd39a3
--- /dev/null
+++ b/pkgs/development/python-modules/pyopenjtalk/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+
+  setuptools,
+  setuptools-scm,
+  cython,
+  cmake,
+  numpy,
+  oldest-supported-numpy,
+  tqdm,
+}:
+
+let
+  dic-dirname = "open_jtalk_dic_utf_8-1.11";
+  dic-src = fetchzip {
+    url = "https://github.com/r9y9/open_jtalk/releases/download/v1.11.1/${dic-dirname}.tar.gz";
+    hash = "sha256-+6cHKujNEzmJbpN9Uan6kZKsPdwxRRzT3ZazDnCNi3s=";
+  };
+in
+buildPythonPackage {
+  pname = "pyopenjtalk";
+  version = "0-unstable-2025-04-23";
+  pyproject = true;
+
+  # needed because setuptools-scm doesn't like the 0-unstable format
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "VOICEVOX";
+    repo = "pyopenjtalk";
+    rev = "74703b034dd90a1f199f49bb70bf3b66b1728a86";
+    hash = "sha256-UUUYoVEqENKux5N7ucbjcnrZ2+ewwxwP8S0WksaJEAQ=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    cython
+    cmake
+    numpy
+    oldest-supported-numpy
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    numpy
+    tqdm
+  ];
+
+  postInstall = ''
+    ln -s ${dic-src} $out/${python.sitePackages}/pyopenjtalk/${dic-dirname}
+  '';
+
+  meta = {
+    description = "VOICEVOX's fork of the pyopenjtalk text-to-speech library";
+    homepage = "https://github.com/VOICEVOX/pyopenjtalk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..c0666d9ddab3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13510,6 +13510,8 @@ self: super: with self; {
 
   pyopengltk = callPackage ../development/python-modules/pyopengltk { };
 
+  pyopenjtalk = callPackage ../development/python-modules/pyopenjtalk { };
+
   pyopensprinkler = callPackage ../development/python-modules/pyopensprinkler { };
 
   pyopenssl = callPackage ../development/python-modules/pyopenssl { };
