From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.qiskit-aer: mark as broken on darwin
Date: Fri, 28 Nov 2025 13:32:21 +0000
Message-ID: <465944.patch.a4914abbee03@nixpkgs.nixlore.dev>
In-Reply-To: <465944@nixpkgs.nixlore.dev>
References: <465944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465944/commits/a4914abbee032e92a96a3b0b9ba3fcbaf980c4ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf8099f71fd4909c12a267ae0696c12bc4e9c2f4)
---
 pkgs/development/python-modules/qiskit-aer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index fbddc8afd082..a4f99229d000 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  pythonOlder,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   blas,
@@ -76,6 +76,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "High performance simulators for Qiskit";
+    # broken on darwin for unknown reasons
+    broken = stdenv.isDarwin;
     homepage = "https://qiskit.github.io/qiskit-aer/";
     downloadPage = "https://github.com/QISKit/qiskit-aer/releases";
     changelog = "https://qiskit.github.io/qiskit-aer/release_notes.html";
