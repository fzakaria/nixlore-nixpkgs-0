From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11
Date: Sun, 12 Jul 2026 11:42:30 +0000
Message-ID: <541022.patch.52ad0d9fda9c@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022/commits/52ad0d9fda9c734ff2e3800d08386a63776b8474
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Track the master revision used by F-Droid, use the standalone gradlew-fdroid package, and pin ruamel.yaml to Debian's version to preserve rewritemeta output compatibility.

Assisted-by: OpenAI Codex, GPT-5
---
 pkgs/by-name/fd/fdroidserver/package.nix | 100 +++++++++++++----------
 1 file changed, 56 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index 1251286670c0..f2186b511a3a 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -1,33 +1,44 @@
 {
   lib,
+  stdenv,
   fetchFromGitLab,
   python3Packages,
   fetchPypi,
   apksigner,
+  gradlew-fdroid,
   installShellFiles,
+  withLibvirt ? false,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    _final: prev: {
+      # Match Debian Trixie's version because ruamel.yaml output changes can break
+      # `fdroid rewritemeta`.
+      ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs {
+        version = "0.18.10";
+        src = fetchPypi {
+          pname = "ruamel.yaml";
+          version = "0.18.10";
+          hash = "sha256-IMhqsprCFT+ApCjhJUqK32htM4PfBEkFFMo7eaNi21g=";
+        };
+      };
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "fdroidserver";
-  version = "2.4.5";
+  version = "2.4.5-unstable-2026-06-11";
 
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    tag = finalAttrs.version;
-    hash = "sha256-AiDhtYpaOXTRVY5QA7fOgfGbpCtdJYzt3tnY2lrGJao=";
+    rev = "00932d0a715b43b3ecf8da44826abf2ba65dd8b4";
+    hash = "sha256-ye+Zv8WreTXS+1dZZ6b56zPiRmcBrM2ea2nFcotrduQ=";
   };
 
-  pythonRelaxDeps = [
-    "androguard"
-    "pyasn1"
-    "pyasn1-modules"
-    "ruamel-yaml"
-    "ruamel.yaml"
-  ];
-
   pythonRemoveDeps = [
     "puremagic" # Only used as a fallback when magic is not installed
   ];
@@ -38,55 +49,56 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   preConfigure = ''
-    ${python3Packages.python.pythonOnBuildForHost.interpreter} setup.py compile_catalog
+    ${pythonPackages.python.pythonOnBuildForHost.interpreter} setup.py compile_catalog
   '';
 
   postInstall = ''
-    patchShebangs gradlew-fdroid
-    install -m 0755 gradlew-fdroid $out/bin
     installShellCompletion --cmd fdroid \
       --bash completion/bash-completion
   '';
 
   nativeBuildInputs = [ installShellFiles ];
 
-  build-system = with python3Packages; [
+  build-system = with pythonPackages; [
     setuptools
     babel
   ];
 
-  dependencies = with python3Packages; [
-    asn1crypto
-    androguard
-    biplist
-    clint
-    defusedxml
-    gitpython
-    libcloud
-    libvirt-python
-    magic
-    mwclient
-    oscrypto
-    paramiko
-    pillow
-    platformdirs
-    pyasn1
-    pyasn1-modules
-    pycountry
-    python-vagrant
-    pyyaml
-    qrcode
-    requests
-    ruamel-yaml
-    sdkmanager
-    yamllint
-  ];
+  dependencies =
+    with pythonPackages;
+    [
+      androguard
+      asn1crypto
+      defusedxml
+      gitpython
+      magic
+      oscrypto
+      paramiko
+      pillow
+      platformdirs
+      progress
+      python-vagrant
+      pyyaml
+      qrcode
+      requests
+      ruamel-yaml
+      sdkmanager
+      yamllint
+    ]
+    ++ lib.optional withLibvirt libvirt-python
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      biplist
+      pycountry
+    ];
 
   makeWrapperArgs = [
     "--prefix"
     "PATH"
     ":"
-    "${lib.makeBinPath [ apksigner ]}"
+    "${lib.makeBinPath [
+      apksigner
+      gradlew-fdroid
+    ]}"
   ];
 
   # no tests
@@ -96,7 +108,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     homepage = "https://gitlab.com/fdroid/fdroidserver";
-    changelog = "https://gitlab.com/fdroid/fdroidserver/-/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://gitlab.com/fdroid/fdroidserver/-/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Server and tools for F-Droid, the Free Software repository system for Android";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
