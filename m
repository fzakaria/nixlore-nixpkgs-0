From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.showit: unbreak with standard-pkg-resources
Date: Thu, 13 Aug 2026 19:41:04 +0000
Message-ID: <552388.patch.72bdf417b5b0@nixpkgs.nixlore.dev>
In-Reply-To: <552388@nixpkgs.nixlore.dev>
References: <552388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552388/commits/72bdf417b5b09eace6d422c65e6c4c06e6aba32d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/341674325/
---
 pkgs/development/python-modules/showit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/showit/default.nix b/pkgs/development/python-modules/showit/default.nix
index 5d22ce607c53..e96a9e2553a0 100644
--- a/pkgs/development/python-modules/showit/default.nix
+++ b/pkgs/development/python-modules/showit/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   numpy,
   matplotlib,
+  standard-pkg-resources,
   pytestCheckHook,
 }:
 
@@ -27,6 +28,7 @@ buildPythonPackage {
   dependencies = [
     numpy
     matplotlib
+    standard-pkg-resources
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
