From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iocsearcher: 2.4.8 -> 2.5.7
Date: Sat, 06 Dec 2025 21:07:15 +0000
Message-ID: <468532.patch.2640712df17c@nixpkgs.nixlore.dev>
In-Reply-To: <468532@nixpkgs.nixlore.dev>
References: <468532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468532/commits/2640712df17cc4428c14d2a2ba184f9642e77375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/malicialab/iocsearcher/compare/v2.4.8...v2.5.7

Changelog: https://github.com/malicialab/iocsearcher/releases/tag/v2.5.7
---
 .../development/python-modules/iocsearcher/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index b6cffd906c58..67c18054eedb 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -15,24 +15,20 @@
   pdfminer-six,
   phonenumbers,
   python-magic,
-  pythonOlder,
   readabilipy,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "iocsearcher";
-  version = "2.4.8";
+  version = "2.5.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "malicialab";
     repo = "iocsearcher";
-    # https://github.com/malicialab/iocsearcher/issues/6
-    rev = "be29cb4090284155b49a358e7fe2d24371b6a981";
-    hash = "sha256-LMpFK1Z1KaKUCm/X9Sh+Gp9GNKrGWp7N4UjAOVkhmSU=";
+    tag = "v${version}";
+    hash = "sha256-qykPMtdGjys6d1cdP6cM/lmtU5WR/jk9tc9g+8uc31E=";
   };
 
   build-system = [ setuptools ];
