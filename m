From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyais: enable darwin support
Date: Tue, 23 Sep 2025 15:04:35 +0000
Message-ID: <445559.patch.51171d5e4738@nixpkgs.nixlore.dev>
In-Reply-To: <445559@nixpkgs.nixlore.dev>
References: <445559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445559/commits/51171d5e4738f918c37c1ef3e64b136851516fdb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyais/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pyais/default.nix b/pkgs/development/python-modules/pyais/default.nix
index 17ffd08d4aae..30c43abcfe81 100644
--- a/pkgs/development/python-modules/pyais/default.nix
+++ b/pkgs/development/python-modules/pyais/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   attrs,
   bitarray,
   buildPythonPackage,
@@ -23,6 +24,8 @@ buildPythonPackage rec {
     hash = "sha256-CLsUVARpyxOshvrHY+NoVi0HSvn1R02jDnMqn0sRGgM=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -39,6 +42,11 @@ buildPythonPackage rec {
     "tests/test_examples.py"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # OSError: [Errno 48] Address already in use
+    "test_full_message_flow"
+  ];
+
   meta = with lib; {
     description = "Module for decoding and encoding AIS messages (AIVDM/AIVDO)";
     homepage = "https://github.com/M0r13n/pyais";
