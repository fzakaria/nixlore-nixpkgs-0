From: "Sayuri Nekomiya" <contactme@awsl.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] evil-winrm-py: fix pypsrp transport compatibility
Date: Sat, 19 Sep 2026 06:35:36 +0000
Message-ID: <564799.patch.c9ac205bbdc6@nixpkgs.nixlore.dev>
In-Reply-To: <564799@nixpkgs.nixlore.dev>
References: <564799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564799/commits/c9ac205bbdc65238ad0e74a3a4d0e7dc8d29f1d0
X-GitHub-Login: YuriNek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve the upstream pypsrp 0.8.1 constraint by adding and selecting a legacy version option. Version 0.9.1 passes arguments unsupported by the custom WSMan transport, causing connection setup to fail. Restrict dependency relaxation to prompt_toolkit and tqdm.

Assisted-by: OpenCode (OpenAI gpt-6-astra)
---
 pkgs/by-name/ev/evil-winrm-py/package.nix          |  7 +++++--
 pkgs/development/python-modules/pypsrp/default.nix | 10 ++++++++--
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
index 4eb8e297b66d..11dc75e9413a 100644
--- a/pkgs/by-name/ev/evil-winrm-py/package.nix
+++ b/pkgs/by-name/ev/evil-winrm-py/package.nix
@@ -20,7 +20,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-xB+JLeh5MUWHd9wWLEVFLkN4QxyRaaa1p6442hsshXc=";
   };
 
-  pythonRelaxDeps = true;
+  pythonRelaxDeps = [
+    "prompt_toolkit"
+    "tqdm"
+  ];
 
   # Removes the additional binary ewp
   postPatch = ''
@@ -33,7 +36,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies =
     with python3Packages;
     [
-      pypsrp
+      (pypsrp.override { legacy = true; })
       prompt-toolkit
       tqdm
     ]
diff --git a/pkgs/development/python-modules/pypsrp/default.nix b/pkgs/development/python-modules/pypsrp/default.nix
index 908a539a6916..08fb53783791 100644
--- a/pkgs/development/python-modules/pypsrp/default.nix
+++ b/pkgs/development/python-modules/pypsrp/default.nix
@@ -16,18 +16,24 @@
   requests-credssp,
   setuptools,
   xmldiff,
+  # evil-winrm-py requires the 0.8.1 WSMan transport API.
+  legacy ? false,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pypsrp";
-  version = "0.9.1";
+  version = if legacy then "0.8.1" else "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pypsrp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a0xTYrdy0SwYQ7NS/hm80BAarjhUazP/I/J7PlsIWIM=";
+    hash =
+      if legacy then
+        "sha256-Pwfc9e39sYPdcHN1cZtxxGEglEYzPp4yOYLD5/4SSiU="
+      else
+        "sha256-a0xTYrdy0SwYQ7NS/hm80BAarjhUazP/I/J7PlsIWIM=";
   };
 
   build-system = [ setuptools ];
