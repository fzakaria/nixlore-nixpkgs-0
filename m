From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vxi11: drop
Date: Thu, 27 Nov 2025 17:29:23 +0000
Message-ID: <465682.patch.19b0e3afd9f3@nixpkgs.nixlore.dev>
In-Reply-To: <465682@nixpkgs.nixlore.dev>
References: <465682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465682/commits/19b0e3afd9f3c797a8f16702a63d3374808a2b10
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken [1] and its last release was in 2017 [2].

[1] https://hydra.nixos.org/build/314267474
[2] https://github.com/python-ivi/python-vxi11/tags
---
 .../python-modules/vxi11/default.nix          | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/vxi11/default.nix

diff --git a/pkgs/development/python-modules/vxi11/default.nix b/pkgs/development/python-modules/vxi11/default.nix
deleted file mode 100644
index 42da810a5902..000000000000
--- a/pkgs/development/python-modules/vxi11/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  fetchpatch2,
-}:
-
-buildPythonPackage rec {
-  pname = "python-vxi11";
-  version = "0.9";
-  format = "setuptools";
-
-  # no tests in PyPI tarball
-  src = fetchFromGitHub {
-    owner = "python-ivi";
-    repo = "python-vxi11";
-    rev = "v${version}";
-    sha256 = "1xv7chp7rm0vrvbz6q57fpwhlgjz461h08q9zgmkcl2l0w96hmsn";
-  };
-
-  patches = [
-    # set of patches from python-ivi/python-vxi11#47
-
-    # Fix deprecation warning
-    (fetchpatch2 {
-      url = "https://github.com/python-ivi/python-vxi11/commit/00722b1b8810ac38bfb47e8c49437055b600dfff.patch?full_index=1";
-      hash = "sha256-fZDhg578UY/Q/2li1EmL5WTPx1OUfyebzvvBVK/IyDU=";
-    })
-
-    # Removes nose dependency
-    (fetchpatch2 {
-      url = "https://github.com/python-ivi/python-vxi11/commit/a8ad324d645d6f7215f207f2cc2988dc49859698.patch?full_index=1";
-      hash = "sha256-nkH6ww4jBypEmZeatEb8fpFTB7x/AMppeEmuH9a4v6I=";
-    })
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "VXI-11 driver for controlling instruments over Ethernet";
-    mainProgram = "vxi11-cli";
-    homepage = "https://github.com/python-ivi/python-vxi11";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bgamari ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 44d1093b1bc6..6b9f2d3d2532 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -497,6 +497,7 @@ mapAliases {
   vega_datasets = throw "'vega_datasets' has been renamed to/replaced by 'vega-datasets'"; # Converted to throw 2025-10-29
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-29
   vulcan-api = throw "vulcan-api has been removed. Their API has changed and they don't allow access from unofficial software anymore."; # added 2025-09-05
+  vxi11 = throw "'vxi11' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-27
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b091bd7ce673..16eb91fa6f3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20264,8 +20264,6 @@ self: super: with self; {
 
   vulture = callPackage ../development/python-modules/vulture { };
 
-  vxi11 = callPackage ../development/python-modules/vxi11 { };
-
   vyper = callPackage ../development/compilers/vyper { };
 
   w1thermsensor = callPackage ../development/python-modules/w1thermsensor { };
