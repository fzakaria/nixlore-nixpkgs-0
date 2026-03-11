From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] krr: 1.7.1 -> 1.28.0
Date: Wed, 11 Mar 2026 18:59:40 +0000
Message-ID: <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
In-Reply-To: <498992@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992/commits/57df6b7284a3a70c971657338a3d77d07c9b6e83
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krr/package.nix | 43 +++++++++++++++++++++------------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
index 22df57c2f39c..0a6a97b7f916 100644
--- a/pkgs/by-name/kr/krr/package.nix
+++ b/pkgs/by-name/kr/krr/package.nix
@@ -8,45 +8,56 @@
 
 python3.pkgs.buildPythonPackage (finalAttrs: {
   pname = "krr";
-  version = "1.7.1";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robusta-dev";
     repo = "krr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bc1Ql3z/UmOXE2RJYC5/sE4a3MFdE06I3HwKY+SdSlk=";
+    hash = "sha256-1wCvoqlFBgC7SSPdq13q4CjR/rJnhv5g/xrty9YUQtg=";
   };
 
-  postPatch = ''
-    substituteInPlace robusta_krr/__init__.py \
-      --replace-warn '1.7.0-dev' '${finalAttrs.version}'
-
-    substituteInPlace pyproject.toml \
-      --replace-warn '1.7.0-dev' '${finalAttrs.version}' \
-      --replace-fail 'aiostream = "^0.4.5"' 'aiostream = "*"' \
-      --replace-fail 'kubernetes = "^26.1.0"' 'kubernetes = "*"' \
-      --replace-fail 'pydantic = "1.10.7"' 'pydantic = "*"' \
-      --replace-fail 'typer = { extras = ["all"], version = "^0.7.0" }' 'typer = { extras = ["all"], version = "*" }'
-  '';
+  pythonRelaxDeps = [
+    "idna"
+    "kubernetes"
+    "numpy"
+    "pandas"
+    "prometheus-api-client"
+    "pydantic"
+    "pyyaml"
+    "setuptools"
+    "tenacity"
+    "typing-extensions"
+    "typer"
+  ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     aiostream
     alive-progress
+    cachetools
     kubernetes
     numpy
     poetry-core
     prometheus-api-client
     prometrix
     pydantic_1
+    pyyaml
     slack-sdk
+    tenacity
     typer
+    typing-extensions
+    setuptools
   ];
 
   nativeCheckInputs = with python3.pkgs; [
+    pytest-asyncio
     pytestCheckHook
   ];
 
+  # https://github.com/robusta-dev/krr/issues/435
+  doCheck = false;
+
   pythonImportsCheck = [
     "robusta_krr"
   ];
@@ -65,9 +76,9 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
       reduces costs and improves performance.
     '';
     homepage = "https://github.com/robusta-dev/krr";
-    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${finalAttrs.src.rev}";
+    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ themadbit ];
     mainProgram = "krr";
   };
 })
