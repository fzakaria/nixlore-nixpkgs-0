From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-core: disable pytestCheck on darwin
Date: Mon, 23 Nov 2026 11:55:54 +0000
Message-ID: <592090.patch.44e34f6054f4@nixpkgs.nixlore.dev>
In-Reply-To: <592090@nixpkgs.nixlore.dev>
References: <592090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592090/commits/44e34f6054f4aef507091b71716dfadb17ff6a16
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
