From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python313Packages.prompt-toolkit: add missing input
Date: Sat, 16 Aug 2025 11:10:12 +0000
Message-ID: <434200.patch.3dc28e48eb2d@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/3dc28e48eb2dfe14095b6955b11a4f3541bdfe8f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prompt-toolkit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
index 415d869aa48a..d629c44ecb12 100644
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pkgs,
   pytestCheckHook,
   setuptools,
   wcwidth,
@@ -26,6 +27,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pkgs.pandoc ];
+
   dependencies = [ wcwidth ];
 
   nativeCheckInputs = [ pytestCheckHook ];
