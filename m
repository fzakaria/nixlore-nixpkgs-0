From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.cirq-core: fix build
Date: Mon, 23 Mar 2026 11:20:17 +0000
Message-ID: <502527.patch.81905444163a@nixpkgs.nixlore.dev>
In-Reply-To: <502527@nixpkgs.nixlore.dev>
References: <502527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502527/commits/81905444163afcc413ad7cca5c33f8f8ddfdccec
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://github.com/quantumlib/Cirq/pull/7761
---
 .../development/python-modules/cirq-core/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/cirq-core/default.nix b/pkgs/development/python-modules/cirq-core/default.nix
index f14dc0b8c569..7ebedaaf9686 100644
--- a/pkgs/development/python-modules/cirq-core/default.nix
+++ b/pkgs/development/python-modules/cirq-core/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -49,6 +50,17 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/${pname}";
 
+  patches = [
+    # Upstream PR: https://github.com/quantumlib/Cirq/pull/7761
+    (fetchpatch {
+      name = "python-3.14.patch";
+      url = "https://github.com/quantumlib/Cirq/commit/9aea3bad824cac77031c163d6d6f5cf3e01cfe80.patch";
+      stripLen = 1;
+      includes = [ "cirq/ops/linear_combinations_test.py" ];
+      hash = "sha256-Ggcaswrdx6mOfNOwlbWE2ix7aZWt3/Fljb4i1ow+lUU=";
+    })
+  ];
+
   pythonRelaxDeps = [ "matplotlib" ];
 
   build-system = [ setuptools ];
