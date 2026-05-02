From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waymore: 6.5 -> 8.7
Date: Sat, 02 May 2026 17:57:20 +0000
Message-ID: <515919.patch.c28bb594a3f8@nixpkgs.nixlore.dev>
In-Reply-To: <515919@nixpkgs.nixlore.dev>
References: <515919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515919/commits/c28bb594a3f8d7a1bbd6e2ac3f2eec240d395a1a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waymore/package.nix | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
index e3eed35b59a1..54ef5148db7c 100644
--- a/pkgs/by-name/wa/waymore/package.nix
+++ b/pkgs/by-name/wa/waymore/package.nix
@@ -2,26 +2,33 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  waymore,
   testers,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "waymore";
-  version = "6.5";
+  version = "8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xnl-h4ck3r";
     repo = "waymore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3nvdbQydtnk/tod2WyJLAGKKjwTv6Z6JA7+qwqgp2o4=";
+    hash = "sha256-Mis0QbXWNre5H7VyXz6HzgArgQV0AdjUjZDQM+y3j0c=";
   };
 
   preBuild = ''
     export HOME=$(mktemp -d)
   '';
 
+  # Allow version test
+  postPatch = ''
+    substituteInPlace waymore/waymore.py \
+      --replace-fail 'if (sys.stdout.isatty() or (not sys.stdout.isatty() and pipe))' \
+                'if (sys.stdout.isatty() or (not sys.stdout.isatty() and (pipe or "--version" in sys.argv)))'
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
@@ -32,21 +39,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
+    aiohttp
+    psutil
+    pyyaml
     requests
     termcolor
-    pyyaml
-    psutil
-    uritools
     tldextract
   ];
 
   pythonImportsCheck = [ "waymore.waymore" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = waymore;
-    command = "waymore --version";
-    version = "Waymore - v${finalAttrs.version}";
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
 
   meta = {
     description = "Find way more from the Wayback Machine";
