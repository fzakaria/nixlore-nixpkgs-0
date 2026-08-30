From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.troposphere: migrate to pyproject
Date: Sun, 30 Aug 2026 12:32:28 +0000
Message-ID: <558004.patch.256d8db9b2de@nixpkgs.nixlore.dev>
In-Reply-To: <558004@nixpkgs.nixlore.dev>
References: <558004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558004/commits/256d8db9b2de27bd98fa99e7d7f0458490de8f8a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/troposphere/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
index 337bd41f6755..1cfc7125f7c7 100644
--- a/pkgs/development/python-modules/troposphere/default.nix
+++ b/pkgs/development/python-modules/troposphere/default.nix
@@ -4,13 +4,14 @@
   buildPythonPackage,
   cfn-flip,
   fetchFromGitHub,
+  setuptools,
   unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "troposphere";
   version = "4.10.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudtools";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-o8Wq1kRBg4yFozQo02jlR5huBtpuLGZLTkLG5LuoI8s=";
   };
 
-  propagatedBuildInputs = [ cfn-flip ];
+  build-system = [ setuptools ];
+
+  dependencies = [ cfn-flip ];
 
   nativeCheckInputs = [
     awacs
