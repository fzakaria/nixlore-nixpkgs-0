From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: use buildPythonApplication
Date: Wed, 07 Oct 2026 20:32:46 +0000
Message-ID: <571489.patch.0f6b2793eb3e@nixpkgs.nixlore.dev>
In-Reply-To: <571489@nixpkgs.nixlore.dev>
References: <571489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571489/commits/0f6b2793eb3e0f2bf45399a57a2421f09db1f000
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the upstream wheel and use its console entry point instead of
manually installing and wrapping Python modules. Relax the exact
dbus-fast pin to use the version packaged in nixpkgs.

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: OpenAI Codex (GPT-6.1 Sol)
Assisted-by: OpenAI Codex (GPT-6.1 Terra)
---
 pkgs/by-name/th/throttled/package.nix | 29 ++++++++++++---------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 04e391a94d28..f12ba30193a8 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   python3Packages,
   pciutils,
   versionCheckHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "throttled";
   version = "0.13";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erpalma";
@@ -18,43 +18,40 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-k3Lp9FusGA+VPnRBM4ObhXNf6l7JDJaLyJPDeLla0r8=";
   };
 
-  nativeBuildInputs = [ python3Packages.wrapPython ];
+  build-system = [ python3Packages.setuptools ];
 
-  pythonPath = [ python3Packages.dbus-fast ];
+  dependencies = with python3Packages; [
+    configparser
+    dbus-fast
+  ];
+
+  pythonRelaxDeps = [ "dbus-fast" ];
 
   # The upstream unit assumes the /opt/throttled venv install location
   postPatch = ''
     substituteInPlace systemd/throttled.service \
       --replace-fail '/opt/throttled/venv/bin/throttled' \
-      '${placeholder "out"}/bin/throttled.py'
+      '${placeholder "out"}/bin/throttled'
 
     substituteInPlace throttled.py --replace-fail "'setpci'" "'${lib.getExe' pciutils "setpci"}'"
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m755 -t $out/bin throttled.py
-    install -D -m644 -t $out/${python3Packages.python.sitePackages} mmio.py throttled_version.py
+  postInstall = ''
     install -D -m644 -t $out/etc etc/*
     install -D -m644 -t $out/lib/systemd/system systemd/*
-
-    runHook postInstall
   '';
 
-  postFixup = "wrapPythonPrograms";
+  pythonImportsCheck = [ "throttled" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
-  env.PYTHONDONTWRITEBYTECODE = "1";
-  versionCheckKeepEnvironment = "PYTHONDONTWRITEBYTECODE";
 
   meta = {
     description = "Fix for Intel CPU throttling issues";
     homepage = "https://github.com/erpalma/throttled";
     changelog = "https://github.com/erpalma/throttled/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    mainProgram = "throttled.py";
+    mainProgram = "throttled";
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
   };
