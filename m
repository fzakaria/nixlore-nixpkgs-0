From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/95] python3Packages.cfn-lint: patch a test issue
Date: Sat, 23 Aug 2025 07:46:39 +0000
Message-ID: <436107.patch.1a96a3293b67@nixpkgs.nixlore.dev>
In-Reply-To: <436107@nixpkgs.nixlore.dev>
References: <436107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436107/commits/1a96a3293b679df76894459649d7a890417cf6f8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #432354
https://hydra.nixos.org/build/305388763/nixlog/2/tail
---
 pkgs/development/python-modules/cfn-lint/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index b13885318ae2..48846f063507 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -34,6 +34,13 @@ buildPythonPackage rec {
     hash = "sha256-s0CYQ6r3rA1PEiZ9LLFL3RC2PdfCgZHTqQ9nZUi1m+Q=";
   };
 
+  # https://github.com/aws-cloudformation/cfn-lint/pull/4208
+  # [W2531: ...] (Runtime 'nodejs18.x' was deprecated on '2025-07-31'...
+  postPatch = ''
+    substituteInPlace test/fixtures/templates/good/generic.yaml \
+      --replace-fail 'Runtime: nodejs18.x' 'Runtime: nodejs22.x'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
