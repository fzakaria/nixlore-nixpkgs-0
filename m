From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/39] apkid: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:53 +0000
Message-ID: <518115.patch.fd6433024f03@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/fd6433024f03d0b826528323ac6f0c9435ecccba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apkid/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apkid/package.nix b/pkgs/by-name/ap/apkid/package.nix
index db52137908a9..7bdcb5a32e87 100644
--- a/pkgs/by-name/ap/apkid/package.nix
+++ b/pkgs/by-name/ap/apkid/package.nix
@@ -2,9 +2,10 @@
   lib,
   fetchFromGitHub,
   python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apkid";
   version = "3.1.0";
   pyproject = true;
@@ -22,11 +23,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace "yara-python-dex>=1.0.1" "yara-python"
   '';
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [ yara-python ];
+  dependencies = with python3Packages; [ yara-python ];
 
-  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   preBuild = ''
     # Prepare the YARA rules
