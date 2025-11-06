From: "Quag" <quaggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.segments: fix build (remove clldutils)
Date: Thu, 06 Nov 2025 05:37:27 +0000
Message-ID: <459043.patch.e8e59291230f@nixpkgs.nixlore.dev>
In-Reply-To: <459043@nixpkgs.nixlore.dev>
References: <459043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459043/commits/e8e59291230fccb1061ae32968ff2ab6889b7612
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

segments 2.3.0 removed dependency on clldutils (broken).
https://github.com/cldf/segments/commit/82bc9bde99fd9f5be468b9aaa4d46995cef9050b
---
 pkgs/development/python-modules/segments/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/segments/default.nix b/pkgs/development/python-modules/segments/default.nix
index 94063cfdcaf9..58c6d711cbba 100644
--- a/pkgs/development/python-modules/segments/default.nix
+++ b/pkgs/development/python-modules/segments/default.nix
@@ -6,7 +6,6 @@
   setuptools,
   regex,
   csvw,
-  clldutils,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-mock,
@@ -30,7 +29,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     regex
     csvw
-    clldutils
   ];
 
   nativeCheckInputs = [
