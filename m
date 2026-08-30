From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.streamcontroller-plugin-tools: migrate to pyproject
Date: Sun, 30 Aug 2026 15:11:52 +0000
Message-ID: <558077.patch.659d9b532ab6@nixpkgs.nixlore.dev>
In-Reply-To: <558077@nixpkgs.nixlore.dev>
References: <558077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558077/commits/659d9b532ab69b2da2fb14feb0a8634068c9cce2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/streamcontroller-plugin-tools/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix b/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix
index 74db135c1f04..39a81464ba87 100644
--- a/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix
+++ b/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix
@@ -2,13 +2,14 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  setuptools,
   loguru,
   rpyc,
 }:
 buildPythonPackage rec {
   pname = "streamcontroller-plugin-tools";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StreamController";
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-dQZPRSzHhI3X+Pf7miwJlECGFgUfp68PtvwXAmpq5/s=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     loguru
     rpyc
