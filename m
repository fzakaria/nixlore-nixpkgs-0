From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nimbo: modernize
Date: Tue, 13 Jan 2026 13:29:32 +0000
Message-ID: <479685.patch.18dd8c2f7b90@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/18dd8c2f7b90e3f7556957d9d236984d049491fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimbo/package.nix | 44 +++++++++++++++----------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ni/nimbo/package.nix b/pkgs/by-name/ni/nimbo/package.nix
index 661db2d69d89..e1f974e4f1bf 100644
--- a/pkgs/by-name/ni/nimbo/package.nix
+++ b/pkgs/by-name/ni/nimbo/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
   stdenv,
-  python3,
+  awscli,
   fetchFromGitHub,
   installShellFiles,
-  awscli,
+  python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "nimbo";
   version = "0.3.0";
   format = "setuptools";
@@ -15,33 +15,40 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "nimbo-sh";
     repo = "nimbo";
-    rev = "v${version}";
-    sha256 = "YC5T02Sw22Uczufbyts8l99oCQW4lPq0gPMRXCoKsvw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YC5T02Sw22Uczufbyts8l99oCQW4lPq0gPMRXCoKsvw=";
   };
 
-  # Rich + Colorama are added in `propagatedBuildInputs`
   postPatch = ''
+    # Wrong format specifier in awscli dependency
     substituteInPlace setup.py \
-      --replace "awscli>=1.19<2.0" "" \
-      --replace "colorama==0.4.3" "" \
-      --replace "rich>=10.1.0" ""
+      --replace-fail "awscli>=1.19<2.0" "awscli>=1.19,<2.0"
   '';
 
+  pythonRelaxDeps = [
+    "awscli"
+    "colorama"
+    "rich"
+  ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+
   nativeBuildInputs = [ installShellFiles ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    setuptools
+  dependencies = with python3.pkgs; [
     boto3
-    requests
     click
-    pyyaml
+    colorama
     pydantic
+    pyyaml
+    requests
     rich
-    colorama
+    setuptools
   ];
 
   # nimbo tests require an AWS instance
   doCheck = false;
+
   pythonImportsCheck = [ "nimbo" ];
 
   makeWrapperArgs = [
@@ -51,17 +58,10 @@ python3.pkgs.buildPythonApplication rec {
     (lib.makeBinPath [ awscli ])
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd nimbo \
-      --zsh <(_NIMBO_COMPLETE=source_zsh $out/bin/nimbo) \
-      --bash <(_NIMBO_COMPLETE=source_bash $out/bin/nimbo) \
-      --fish  <(_NIMBO_COMPLETE=source_fish $out/bin/nimbo)
-  '';
-
   meta = {
     description = "Run machine learning jobs on AWS with a single command";
     homepage = "https://github.com/nimbo-sh/nimbo";
     license = lib.licenses.bsl11;
     maintainers = with lib.maintainers; [ noreferences ];
   };
-}
+})
