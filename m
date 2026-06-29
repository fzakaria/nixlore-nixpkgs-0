From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.nnaudio: cleanup
Date: Mon, 29 Jun 2026 15:28:16 +0000
Message-ID: <536703.patch.7d066af661de@nixpkgs.nixlore.dev>
In-Reply-To: <536703@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703/commits/7d066af661de4b9e5b882ea4dca5817929ed9ccc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nnaudio/default.nix          | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nnaudio/default.nix b/pkgs/development/python-modules/nnaudio/default.nix
index 3d54bcdf3d40..159d9a0d137f 100644
--- a/pkgs/development/python-modules/nnaudio/default.nix
+++ b/pkgs/development/python-modules/nnaudio/default.nix
@@ -1,15 +1,21 @@
 {
   lib,
+  stdenv,
+  fetchurl,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchurl,
-  librosa,
-  numpy,
-  pytestCheckHook,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  numpy,
   scipy,
-  stdenv,
   torch,
+
+  # tests
+  librosa,
+  pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 let
@@ -26,6 +32,7 @@ buildPythonPackage (finalAttrs: {
   pname = "nnaudio";
   version = "0.3.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "KinWaiCheuk";
