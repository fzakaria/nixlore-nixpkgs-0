From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] offpunk: 3.0 -> 3.1
Date: Sun, 15 Mar 2026 05:57:40 +0000
Message-ID: <500000.patch.9eda2f65885e@nixpkgs.nixlore.dev>
In-Reply-To: <500000@nixpkgs.nixlore.dev>
References: <500000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500000/commits/9eda2f65885e2e23ac2741bef8fc3317e65a0db9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offpunk/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index 852cc0ce8507..3f7ae02f4e36 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "offpunk";
-  version = "3.0";
+  version = "3.1";
   pyproject = true;
 
   src = fetchFromSourcehut {
     owner = "~lioploum";
     repo = "offpunk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5SoMa93QbwbsryeHGc3pkkDA8v9eonZvuflSuDV2hmI=";
+    hash = "sha256-RwigItHVNsgq6k3O8YrSMFBaZMJwJSzB6dfnNiYsefY=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -44,11 +44,24 @@ python3Packages.buildPythonApplication (finalAttrs: {
     chardet
     cryptography
     feedparser
+    hatch-requirements-txt
     readability-lxml
     requests
     setproctitle
   ]);
 
+  /*
+    False positive from pythonRuntimeDepsCheckHook:
+      - "bs4" is the import name for beautifulsoup4 (not the PyPI
+        package name)
+      - "file" refers to the system `file` binary, not a Python
+        package
+  */
+  pythonRemoveDeps = [
+    "bs4"
+    "file"
+  ];
+
   postInstall = ''
     installManPage man/*.1
   '';
