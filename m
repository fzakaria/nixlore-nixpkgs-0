From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tt-smi: 6.2.0 -> 6.2.1
Date: Fri, 21 Aug 2026 07:18:33 +0000
Message-ID: <554963.patch.94e6da094c2f@nixpkgs.nixlore.dev>
In-Reply-To: <554963@nixpkgs.nixlore.dev>
References: <554963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554963/commits/94e6da094c2f13ed5a7082282630b6f97186055c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tenstorrent/tt-smi/compare/v6.2.0...v6.2.1

Changelog: https://github.com/tenstorrent/tt-smi/blob/v6.2.1/CHANGELOG.md
---
 pkgs/by-name/tt/tt-smi/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
index 395cfe3787c4..1bc7712c1490 100644
--- a/pkgs/by-name/tt/tt-smi/package.nix
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -8,7 +8,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-smi";
-  version = "6.2.0";
+  version = "6.2.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,12 +16,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tenstorrent";
     repo = "tt-smi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-czlZ2C9GBgpNPsspUSe4lA4AU+8zNmTc5UHzqY/OUV8=";
+    hash = "sha256-4zEoIEv8JYp8oBxk4Jd/ZNeQBOMGV/g3ZwyHj6sj6Bg=";
   };
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
     distro
@@ -40,9 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "tt-umd" ];
 
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
+  nativeCheckInputs = [ versionCheckHook ];
 
   # Fails due to having no tests
   dontUsePytestCheck = true;
