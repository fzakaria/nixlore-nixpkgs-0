From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-core: disable pytestCheck on darwin
Date: Thu, 26 Nov 2026 20:21:40 +0000
Message-ID: <593819.patch.faa55a36d6be@nixpkgs.nixlore.dev>
In-Reply-To: <593819@nixpkgs.nixlore.dev>
References: <593819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593819/commits/faa55a36d6bee725f2bf6845912169e9f0ab9d1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44e34f6054f4aef507091b71716dfadb17ff6a16)
---
 pkgs/development/python-modules/proton-core/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
index 8c1c8ebe3731..d21d5fcd5107 100644
--- a/pkgs/development/python-modules/proton-core/default.nix
+++ b/pkgs/development/python-modules/proton-core/default.nix
@@ -11,6 +11,7 @@
   pytestCheckHook,
   pyotp,
   pytest-cov-stub,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -43,6 +44,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "proton" ];
 
+  # The hook aborts when trying to collect tests on Darwin
+  dontUsePytestCheck = stdenv.hostPlatform.isDarwin;
+
   disabledTestPaths = [
     # Single test, requires internet connection
     "tests/test_alternativerouting.py"
