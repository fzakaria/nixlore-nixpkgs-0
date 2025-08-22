From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] apksigcopier: migrate to buildPythonPackage
Date: Fri, 22 Aug 2025 17:25:17 +0000
Message-ID: <435936.patch.bc9fb2599035@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/bc9fb25990350195665d71c375a6c663998e1c11
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apksigcopier/package.nix      | 83 +------------------
 .../python-modules/apksigcopier/default.nix   | 80 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 83 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/development/python-modules/apksigcopier/default.nix

diff --git a/pkgs/by-name/ap/apksigcopier/package.nix b/pkgs/by-name/ap/apksigcopier/package.nix
index ba13328dafff..6e5308f7bb64 100644
--- a/pkgs/by-name/ap/apksigcopier/package.nix
+++ b/pkgs/by-name/ap/apksigcopier/package.nix
@@ -1,82 +1 @@
-{
-  lib,
-  apksigner,
-  bash,
-  fetchFromGitHub,
-  installShellFiles,
-  pandoc,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "apksigcopier";
-  version = "1.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "obfusk";
-    repo = "apksigcopier";
-    tag = "v${version}";
-    sha256 = "sha256-VuwSaoTv5qq1jKwgBTKd1y9RKUzz89n86Z4UBv7Q51o=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    pandoc
-  ];
-
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
-
-  dependencies = with python3.pkgs; [
-    click
-  ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.makeBinPath [ apksigner ]}"
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail /bin/bash ${bash}/bin/bash
-  '';
-
-  postBuild = ''
-    make ${pname}.1
-  '';
-
-  postInstall = ''
-    installManPage ${pname}.1
-  '';
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/apksigcopier --version | grep "${version}"
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    description = "Copy/extract/patch android apk signatures & compare APKs";
-    mainProgram = "apksigcopier";
-    longDescription = ''
-      apksigcopier is a tool for copying android APK signatures from a signed
-      APK to an unsigned one (in order to verify reproducible builds).
-      It can also be used to compare two APKs with different signatures.
-      Its command-line tool offers four operations:
-
-      * copy signatures directly from a signed to an unsigned APK
-      * extract signatures from a signed APK to a directory
-      * patch previously extracted signatures onto an unsigned APK
-      * compare two APKs with different signatures (requires apksigner)
-    '';
-    homepage = "https://github.com/obfusk/apksigcopier";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ obfusk ];
-  };
-}
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.apksigcopier
diff --git a/pkgs/development/python-modules/apksigcopier/default.nix b/pkgs/development/python-modules/apksigcopier/default.nix
new file mode 100644
index 000000000000..9f645a0939ae
--- /dev/null
+++ b/pkgs/development/python-modules/apksigcopier/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  apksigner,
+  bash,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  installShellFiles,
+  pandoc,
+  setuptools,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "apksigcopier";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "obfusk";
+    repo = "apksigcopier";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VuwSaoTv5qq1jKwgBTKd1y9RKUzz89n86Z4UBv7Q51o=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail /bin/bash ${bash}/bin/bash
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ click ];
+
+  postBuild = ''
+    make apksigcopier.1
+  '';
+
+  postInstall = ''
+    installManPage apksigcopier.1
+  '';
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ apksigner ]}"
+  ];
+
+  pythonImportsCheck = [ "apksigcopier" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Copy/extract/patch android apk signatures & compare APKs";
+    mainProgram = "apksigcopier";
+    longDescription = ''
+      apksigcopier is a tool for copying android APK signatures from a signed
+      APK to an unsigned one (in order to verify reproducible builds).
+      It can also be used to compare two APKs with different signatures.
+      Its command-line tool offers four operations:
+
+      * copy signatures directly from a signed to an unsigned APK
+      * extract signatures from a signed APK to a directory
+      * patch previously extracted signatures onto an unsigned APK
+      * compare two APKs with different signatures (requires apksigner)
+    '';
+    homepage = "https://github.com/obfusk/apksigcopier";
+    changelog = "https://github.com/obfusk/apksigcopier/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ obfusk ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ae1ca4b9da7..89d420071c1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1217,6 +1217,8 @@ self: super: with self; {
 
   apkinspector = callPackage ../development/python-modules/apkinspector { };
 
+  apksigcopier = callPackage ../development/python-modules/apksigcopier { };
+
   apksigtool = callPackage ../development/python-modules/apksigtool { };
 
   aplpy = callPackage ../development/python-modules/aplpy { };
