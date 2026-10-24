From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.qiskit: add qasm3-import optional dependency
Date: Sat, 24 Oct 2026 10:02:47 +0000
Message-ID: <578244.patch.a54e07e480c4@nixpkgs.nixlore.dev>
In-Reply-To: <578244@nixpkgs.nixlore.dev>
References: <578244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578244/commits/a54e07e480c4d9397699943f762309a2403f9c9f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/qiskit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 6e71538433d4..857bd3f15930 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -22,6 +22,7 @@
   typing-extensions,
 
   # optional dependencies
+  qiskit-qasm3-import,
   matplotlib,
   pydot,
   pillow,
@@ -73,6 +74,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
+    qasm3-import = [
+      qiskit-qasm3-import
+    ];
     visualization = [
       matplotlib
       pydot
