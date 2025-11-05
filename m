From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.torchcrepe: cleanup
Date: Wed, 05 Nov 2025 20:43:16 +0000
Message-ID: <458936.patch.39871e695d0f@nixpkgs.nixlore.dev>
In-Reply-To: <458936@nixpkgs.nixlore.dev>
References: <458936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458936/commits/39871e695d0f51d91a7a0943158b5bf1d8343754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchcrepe/default.nix        | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torchcrepe/default.nix b/pkgs/development/python-modules/torchcrepe/default.nix
index 86fb24eb3875..d9b188064e72 100644
--- a/pkgs/development/python-modules/torchcrepe/default.nix
+++ b/pkgs/development/python-modules/torchcrepe/default.nix
@@ -2,24 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   librosa,
-  pytestCheckHook,
-  pythonOlder,
   resampy,
   scipy,
-  setuptools,
   torch,
   torchaudio,
   tqdm,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage {
   pname = "torchcrepe";
   version = "0.0.24";
   pyproject = true;
-  build-system = [ setuptools ];
-
-  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "maxrmorrison";
@@ -29,6 +31,8 @@ buildPythonPackage {
     hash = "sha256-w2T8D3ATCHVBCBhMdLSYdV0yb9vUYwZLz+B2X2gteEU=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     librosa
     resampy
