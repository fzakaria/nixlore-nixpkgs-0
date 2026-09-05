From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vodozemac: execute tests
Date: Sat, 05 Sep 2026 16:29:40 +0000
Message-ID: <560253.patch.97249804a656@nixpkgs.nixlore.dev>
In-Reply-To: <560253@nixpkgs.nixlore.dev>
References: <560253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560253/commits/97249804a6563737c3eed9dafb642e3d011188e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/vodozemac/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/vodozemac/default.nix b/pkgs/development/python-modules/vodozemac/default.nix
index c66213e8e731..d50225b6f73b 100644
--- a/pkgs/development/python-modules/vodozemac/default.nix
+++ b/pkgs/development/python-modules/vodozemac/default.nix
@@ -1,7 +1,9 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  hypothesis,
   lib,
+  pytestCheckHook,
   rustPlatform,
 }:
 
@@ -27,6 +29,16 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
   ];
 
+  preCheck = ''
+    # do not shadow imports
+    rm -r vodozemac
+  '';
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Python bindings for vodozemac";
     homepage = "https://github.com/matrix-nio/vodozemac-python";
