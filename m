From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/57] python314Packages.aiounittest: disable
Date: Wed, 07 Jan 2026 18:10:58 +0000
Message-ID: <477824.patch.4561dae69d93@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/4561dae69d9381aebb3c2cf710b4226752313f1d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with

    AttributeError: 'TestCaseFunction' object has no attribute '_instance'.
---
 pkgs/development/python-modules/aiounittest/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aiounittest/default.nix b/pkgs/development/python-modules/aiounittest/default.nix
index 064dd13703ef..320b1ed0dcdc 100644
--- a/pkgs/development/python-modules/aiounittest/default.nix
+++ b/pkgs/development/python-modules/aiounittest/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  pythonAtLeast,
   wrapt,
 }:
 
@@ -12,6 +13,9 @@ buildPythonPackage rec {
   version = "1.5.0";
   pyproject = true;
 
+  # https://github.com/kwarunek/aiounittest/issues/28
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "kwarunek";
     repo = "aiounittest";
