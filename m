From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.strenum: 0.4.15 -> 0.5.0
Date: Thu, 05 Nov 2026 00:50:03 +0000
Message-ID: <583407.patch.601812ef0732@nixpkgs.nixlore.dev>
In-Reply-To: <583407@nixpkgs.nixlore.dev>
References: <583407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583407/commits/601812ef07320d07312e01fadb2f08d9db87bf41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/irgeek/StrEnum/releases/tag/v0.5.0
---
 .../python-modules/strenum/default.nix        | 31 +++++++------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/strenum/default.nix b/pkgs/development/python-modules/strenum/default.nix
index 0f3d92031840..59779487bce0 100644
--- a/pkgs/development/python-modules/strenum/default.nix
+++ b/pkgs/development/python-modules/strenum/default.nix
@@ -2,42 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+  pytest-cov-stub,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "strenum";
-  version = "0.4.15";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irgeek";
     repo = "StrEnum";
     tag = "v${version}";
-    hash = "sha256-LrDLIWiV/zIbl7CwKh7DAy4LoLyY7+hfUu8nqduclnA=";
+    hash = "sha256-TnCyMDMPEqFiNrLsgmIX47l7RYU8UFo5p/bqJTzjPmI=";
   };
 
-  patches = [
-    # Replace SafeConfigParser and readfp, https://github.com/milanmeu/aioaseko/pull/6
-    (fetchpatch {
-      name = "replace-safeconfigparser.patch";
-      url = "https://github.com/irgeek/StrEnum/commit/896bef1b7e4a50c8b53d90c8d2fb5c0164f08ecd.patch";
-      hash = "sha256-dmmEzhy17huclo1wOubpBUDc2L7vqEU5b/6a5loM47A=";
-    })
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace '"pytest-runner"' ""
-    substituteInPlace pytest.ini \
-      --replace " --cov=strenum --cov-report term-missing --black --pylint" ""
-  '';
-
-  nativeBuildInputs = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "strenum" ];
 
