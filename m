From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.napalm: remove telnetlib usage
Date: Tue, 22 Jul 2025 07:56:19 +0000
Message-ID: <427379.patch.e091de9f6ca2@nixpkgs.nixlore.dev>
In-Reply-To: <427379@nixpkgs.nixlore.dev>
References: <427379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427379/commits/e091de9f6ca2ae8903c30a586543cc6aee2f8a9f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead it now uses a telnetlib vendored in netmiko.

(cherry picked from commit 9c8f813aa9a7d11af9d4edac8e837ae841e9bcd2)
---
 pkgs/development/python-modules/napalm/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
index c942625fe891..07da3c408cf6 100644
--- a/pkgs/development/python-modules/napalm/default.nix
+++ b/pkgs/development/python-modules/napalm/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pythonOlder,
 
   # build-system
@@ -46,6 +47,16 @@ buildPythonPackage rec {
     hash = "sha256-Abw3h69qTFwOOFeAfivqAIWLozErJ1yZZfx7CbMy1AI=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/napalm-automation/napalm/commit/7e509869f7cb56892380629d1cb5f99e3e2c6190.patch";
+      hash = "sha256-vJDACa5SmSJ/rcmKEow4Prqju/jYcCrzGpTdEYsAPq0=";
+      includes = [
+        "napalm/ios/ios.py"
+      ];
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
