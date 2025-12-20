From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] python3Packages.pynintendoparental: 1.1.3 -> 2.1.3
Date: Sat, 20 Dec 2025 10:31:23 +0000
Message-ID: <472664.patch.1c648d61510c@nixpkgs.nixlore.dev>
In-Reply-To: <472664@nixpkgs.nixlore.dev>
References: <472664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472664/commits/1c648d61510c2e4b38f46ef28101b87e2b68869b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pantherale0/pynintendoparental/compare/1.1.3...2.1.3

Changelog: https://github.com/pantherale0/pynintendoparental/releases/tag/2.1.3
---
 .../python-modules/pynintendoparental/default.nix    | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynintendoparental/default.nix b/pkgs/development/python-modules/pynintendoparental/default.nix
index a3c81a46cfdf..910680c6c842 100644
--- a/pkgs/development/python-modules/pynintendoparental/default.nix
+++ b/pkgs/development/python-modules/pynintendoparental/default.nix
@@ -3,26 +3,32 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  python-dotenv,
+  pynintendoauth,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pynintendoparental";
-  version = "1.1.3";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pantherale0";
     repo = "pynintendoparental";
     tag = version;
-    hash = "sha256-mH34BcbK3qyB2sAmVyAQz6GhI+xWAdRHagZzLVI9gr8=";
+    hash = "sha256-47usTrCxHpbUFI2NEmjtumeliRrlYXfPz7VSUE1Vd8Q=";
   };
 
+  postPatch = ''
+    substituteInPlace pynintendoparental/_version.py \
+      --replace-fail '__version__ = "0.0.0"' '__version__ = "${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
+    pynintendoauth
   ];
 
   pythonImportsCheck = [ "pynintendoparental" ];
