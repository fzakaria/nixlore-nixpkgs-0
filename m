From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fica: fix
Date: Sat, 08 Aug 2026 23:13:40 +0000
Message-ID: <550636.patch.ead9772816d6@nixpkgs.nixlore.dev>
In-Reply-To: <550636@nixpkgs.nixlore.dev>
References: <550636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550636/commits/ead9772816d6a2d6b8b72c5187ad6f5ace1a41c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fica/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/fica/default.nix b/pkgs/development/python-modules/fica/default.nix
index 73719ab51654..7572997f8303 100644
--- a/pkgs/development/python-modules/fica/default.nix
+++ b/pkgs/development/python-modules/fica/default.nix
@@ -2,10 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # nativeBuildInputs
+  pyprojectVersionPatchHook,
+
+  # dependencies
   docutils,
   pyyaml,
   sphinx,
+
+  # tests
   pytestCheckHook,
   numpy,
 }:
@@ -14,6 +23,7 @@ buildPythonPackage (finalAttrs: {
   pname = "fica";
   version = "0.4.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "chrispyles";
@@ -26,6 +36,11 @@ buildPythonPackage (finalAttrs: {
     poetry-core
   ];
 
+  nativeBuildInputs = [
+    # The 'fica' derivation has version '0.4.1' but .dist-info/METADATA specifies version '0.4.0'
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     docutils
     pyyaml
