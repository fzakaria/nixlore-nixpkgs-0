From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easycrypt,easycrypt-runtest: migrate to by-name
Date: Sun, 22 Feb 2026 14:53:33 +0000
Message-ID: <493045.patch.c7650bd3cecd@nixpkgs.nixlore.dev>
In-Reply-To: <493045@nixpkgs.nixlore.dev>
References: <493045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493045/commits/c7650bd3cecd24183207f7663d099f25c17b7967
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/easycrypt/default.nix       | 72 -------------------
 .../science/logic/easycrypt/runtest.nix       | 26 -------
 pkgs/by-name/ea/easycrypt-runtest/package.nix | 26 +++++++
 pkgs/by-name/ea/easycrypt/package.nix         | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 12 ----
 5 files changed, 98 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/easycrypt/default.nix
 delete mode 100644 pkgs/applications/science/logic/easycrypt/runtest.nix
 create mode 100644 pkgs/by-name/ea/easycrypt-runtest/package.nix
 create mode 100644 pkgs/by-name/ea/easycrypt/package.nix

diff --git a/pkgs/applications/science/logic/easycrypt/default.nix b/pkgs/applications/science/logic/easycrypt/default.nix
deleted file mode 100644
index 494b6c7f3ceb..000000000000
--- a/pkgs/applications/science/logic/easycrypt/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  darwin,
-  fetchFromGitHub,
-  ocamlPackages,
-  dune,
-  why3,
-  python3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "easycrypt";
-  version = "2026.07";
-
-  src = fetchFromGitHub {
-    owner = "easycrypt";
-    repo = "easycrypt";
-    tag = "r${finalAttrs.version}";
-    hash = "sha256-ZJRvMdIv75BcU9r8kJdOF7XtTL5dFNycDMSnZjuSp3I=";
-  };
-
-  nativeBuildInputs =
-    with ocamlPackages;
-    [
-      dune
-      findlib
-      menhir
-      ocaml
-      python3.pkgs.wrapPython
-    ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
-
-  buildInputs = with ocamlPackages; [
-    batteries
-    bitwuzla-cxx
-    dune-build-info
-    dune-site
-    markdown
-    pcre2
-    why3
-    yojson
-    zarith
-  ];
-
-  propagatedBuildInputs = [ why3.out ];
-
-  strictDeps = true;
-
-  postPatch = ''
-    substituteInPlace dune-project --replace-fail '(name easycrypt)' '(name easycrypt)(version ${finalAttrs.version})'
-  '';
-
-  pythonPath = with python3.pkgs; [ pyyaml ];
-
-  installPhase = ''
-    runHook preInstall
-    dune install --prefix $out easycrypt
-    rm $out/bin/ec-runtest
-    wrapPythonProgramsIn "$out/lib/easycrypt/commands" "''${pythonPath[*]}"
-    runHook postInstall
-  '';
-
-  meta = {
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.vbgl ];
-    platforms = lib.platforms.all;
-    homepage = "https://easycrypt.info/";
-    description = "Computer-Aided Cryptographic Proofs";
-    mainProgram = "easycrypt";
-  };
-})
diff --git a/pkgs/applications/science/logic/easycrypt/runtest.nix b/pkgs/applications/science/logic/easycrypt/runtest.nix
deleted file mode 100644
index fb5fd183b1b6..000000000000
--- a/pkgs/applications/science/logic/easycrypt/runtest.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ python3Packages, easycrypt }:
-
-python3Packages.buildPythonApplication {
-  inherit (easycrypt) src version;
-  pyproject = false;
-
-  pname = "easycrypt-runtest";
-
-  dontConfigure = true;
-  dontBuild = true;
-  doCheck = false;
-
-  pythonPath = with python3Packages; [ pyyaml ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp scripts/testing/runtest $out/bin/ec-runtest
-    runHook postInstall
-  '';
-
-  meta = easycrypt.meta // {
-    description = "Testing program for EasyCrypt formalizations";
-    mainProgram = "ec-runtest";
-  };
-}
diff --git a/pkgs/by-name/ea/easycrypt-runtest/package.nix b/pkgs/by-name/ea/easycrypt-runtest/package.nix
new file mode 100644
index 000000000000..fb5fd183b1b6
--- /dev/null
+++ b/pkgs/by-name/ea/easycrypt-runtest/package.nix
@@ -0,0 +1,26 @@
+{ python3Packages, easycrypt }:
+
+python3Packages.buildPythonApplication {
+  inherit (easycrypt) src version;
+  pyproject = false;
+
+  pname = "easycrypt-runtest";
+
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false;
+
+  pythonPath = with python3Packages; [ pyyaml ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp scripts/testing/runtest $out/bin/ec-runtest
+    runHook postInstall
+  '';
+
+  meta = easycrypt.meta // {
+    description = "Testing program for EasyCrypt formalizations";
+    mainProgram = "ec-runtest";
+  };
+}
diff --git a/pkgs/by-name/ea/easycrypt/package.nix b/pkgs/by-name/ea/easycrypt/package.nix
new file mode 100644
index 000000000000..494b6c7f3ceb
--- /dev/null
+++ b/pkgs/by-name/ea/easycrypt/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  ocamlPackages,
+  dune,
+  why3,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "easycrypt";
+  version = "2026.07";
+
+  src = fetchFromGitHub {
+    owner = "easycrypt";
+    repo = "easycrypt";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-ZJRvMdIv75BcU9r8kJdOF7XtTL5dFNycDMSnZjuSp3I=";
+  };
+
+  nativeBuildInputs =
+    with ocamlPackages;
+    [
+      dune
+      findlib
+      menhir
+      ocaml
+      python3.pkgs.wrapPython
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
+
+  buildInputs = with ocamlPackages; [
+    batteries
+    bitwuzla-cxx
+    dune-build-info
+    dune-site
+    markdown
+    pcre2
+    why3
+    yojson
+    zarith
+  ];
+
+  propagatedBuildInputs = [ why3.out ];
+
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace dune-project --replace-fail '(name easycrypt)' '(name easycrypt)(version ${finalAttrs.version})'
+  '';
+
+  pythonPath = with python3.pkgs; [ pyyaml ];
+
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix $out easycrypt
+    rm $out/bin/ec-runtest
+    wrapPythonProgramsIn "$out/lib/easycrypt/commands" "''${pythonPath[*]}"
+    runHook postInstall
+  '';
+
+  meta = {
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+    platforms = lib.platforms.all;
+    homepage = "https://easycrypt.info/";
+    description = "Computer-Aided Cryptographic Proofs";
+    mainProgram = "easycrypt";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00c7d1d8dc99..e095011eefe9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1535,18 +1535,6 @@ with pkgs;
     enableSSH = true;
   };
 
-  easycrypt = callPackage ../applications/science/logic/easycrypt {
-    why3 = pkgs.why3.override {
-      ideSupport = false;
-      coqPackages = {
-        coq = null;
-        flocq = null;
-      };
-    };
-  };
-
-  easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };
-
   easyocr = with python3.pkgs; toPythonApplication easyocr;
 
   espanso-wayland = espanso.override {
