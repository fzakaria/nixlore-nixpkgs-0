From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlever-control: 0.5.48 -> 0.6.0
Date: Tue, 17 Nov 2026 21:37:20 +0000
Message-ID: <589644.patch.420e406a21cc@nixpkgs.nixlore.dev>
In-Reply-To: <589644@nixpkgs.nixlore.dev>
References: <589644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589644/commits/420e406a21cc7bc862c6724337502f51b20c719b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ql/qlever-control/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlever-control/package.nix b/pkgs/by-name/ql/qlever-control/package.nix
index 7b5ec1db58e1..6ee92e68d7a2 100644
--- a/pkgs/by-name/ql/qlever-control/package.nix
+++ b/pkgs/by-name/ql/qlever-control/package.nix
@@ -2,17 +2,18 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nixosTests,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qlever-control";
-  version = "0.5.48";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qlever-dev";
     repo = "qlever-control";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mjWMRXRo2iU8C8fArXTcuVmts67MuCq8nR9dD87nR1g=";
+    hash = "sha256-mi2GH9/mIVg6i9txKO29lUrjM8KlBi/QG0UlUFRV7rc=";
   };
 
   build-system = with python3Packages; [
@@ -26,7 +27,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
     rdflib
     requests-sse
+    rich
     termcolor
+    textual
+    textual-plotext
     tqdm
   ];
 
@@ -38,6 +42,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "qlever"
   ];
 
+  passthru.tests = nixosTests.qlever;
+
   meta = {
     description = "Command-line tool for controlling the QLever graph database";
     homepage = "https://github.com/qlever-dev/qlever-control";
