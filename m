From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python313Packages.dissect-fve: 4.2 -> 4.5
Date: Thu, 27 Nov 2025 19:02:27 +0000
Message-ID: <465706.patch.5d8a4e2186b7@nixpkgs.nixlore.dev>
In-Reply-To: <465706@nixpkgs.nixlore.dev>
References: <465706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465706/commits/5d8a4e2186b75ec2c99664524528affe2db11dc4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fox-it/dissect.fve/compare/4.2...4.5

Changelog: https://github.com/fox-it/dissect.fve/releases/tag/4.5
---
 .../python-modules/dissect-fve/default.nix            | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-fve/default.nix b/pkgs/development/python-modules/dissect-fve/default.nix
index cf05f4451e78..ae9a4badcf54 100644
--- a/pkgs/development/python-modules/dissect-fve/default.nix
+++ b/pkgs/development/python-modules/dissect-fve/default.nix
@@ -7,7 +7,6 @@
   dissect-target,
   fetchFromGitHub,
   pycryptodome,
-  pythonOlder,
   rich,
   setuptools-scm,
   setuptools,
@@ -15,22 +14,16 @@
 
 buildPythonPackage rec {
   pname = "dissect-fve";
-  version = "4.2";
+  version = "4.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.fve";
     tag = version;
-    hash = "sha256-OgagTnt4y6Fzd7jbsCgbkTzcsdnozImfdKI9ew9JaqI=";
+    hash = "sha256-Lg29WJfXvjdhGtkZowzXgH9zzockoGkei1s9hgLr/gg=";
   };
 
-  pythonRelaxDeps = [
-    "pycryptodome"
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
