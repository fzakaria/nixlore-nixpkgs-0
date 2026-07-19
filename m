From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bincopy: enable tests
Date: Sun, 19 Jul 2026 00:50:53 +0000
Message-ID: <543371.patch.ed1ce88df90d@nixpkgs.nixlore.dev>
In-Reply-To: <543371@nixpkgs.nixlore.dev>
References: <543371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543371/commits/ed1ce88df90daf40b21ad3b5fda28c16536635ff
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bincopy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bincopy/default.nix b/pkgs/development/python-modules/bincopy/default.nix
index 2151f44bd692..60e426e49590 100644
--- a/pkgs/development/python-modules/bincopy/default.nix
+++ b/pkgs/development/python-modules/bincopy/default.nix
@@ -6,6 +6,7 @@
   argparse-addons,
   humanfriendly,
   pyelftools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,6 +31,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "bincopy" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "Mangling of various file formats that conveys binary information (Motorola S-Record, Intel HEX, TI-TXT, ELF and binary files)";
     mainProgram = "bincopy";
