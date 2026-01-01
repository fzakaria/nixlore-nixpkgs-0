From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.10.1 -> 4.11.6
Date: Thu, 01 Jan 2026 12:44:36 +0000
Message-ID: <475887.patch.995831286e97@nixpkgs.nixlore.dev>
In-Reply-To: <475887@nixpkgs.nixlore.dev>
References: <475887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475887/commits/995831286e97e7a40aeac7324ed37123af8581f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/commitizen-tools/commitizen/compare/v4.10.1...v4.11.6

Changelog: https://github.com/commitizen-tools/commitizen/blob/v4.11.6/CHANGELOG.md
---
 pkgs/by-name/co/commitizen/package.nix | 34 +++++++++-----------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 3630e07503a6..512a4e18886d 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
-  python3,
-  fetchPypi,
+  python3Packages,
   fetchFromGitHub,
   gitMinimal,
   stdenv,
@@ -10,41 +9,32 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
-let
-  # commitizen 4.9.1 is not compatible with version 3.0.52 of prompt-toolkit
-  python = python3.override {
-    packageOverrides = self: super: {
-      prompt-toolkit = super.prompt-toolkit.overridePythonAttrs (oldAttrs: rec {
-        version = "3.0.51";
-        pname = "prompt_toolkit";
-        src = fetchPypi {
-          inherit pname version;
-          hash = "sha256-kxoWLjsn/JDIbxtIux+yxSjCdhR15XycBt4TMRx7VO0=";
-        };
-      });
-    };
-  };
-  python3Packages = python.pkgs;
-in
+
 python3Packages.buildPythonPackage rec {
   pname = "commitizen";
-  version = "4.10.1";
+  version = "4.11.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-B4V2UPTEXQNASrwGRZbfFOqPuBIFzBM39a5rAC+Hk5Q=";
+    hash = "sha256-7KF7qzBWF8OQLHxXYWHI+zcjBWV7KogMr0FYhitPSTw=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build >= 0.9.17, <0.10.0" "uv-build"
+  '';
+
   pythonRelaxDeps = [
     "argcomplete"
     "decli"
+    "prompt-toolkit"
     "termcolor"
   ];
 
-  build-system = with python3Packages; [ poetry-core ];
+  build-system = with python3Packages; [ uv-build ];
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -75,7 +65,7 @@ python3Packages.buildPythonPackage rec {
     pytest-freezer
     pytest-mock
     pytest-regressions
-    pytest7CheckHook
+    pytestCheckHook
   ]);
 
   versionCheckProgramArg = "version";
