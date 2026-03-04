From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.transformers: 5.2.0 -> 5.3.0
Date: Wed, 04 Mar 2026 20:48:49 +0000
Message-ID: <496691.patch.e9e4e359ac13@nixpkgs.nixlore.dev>
In-Reply-To: <496691@nixpkgs.nixlore.dev>
References: <496691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496691/commits/e9e4e359ac132ed3b6b38768c66f8d6bcbbd0a9f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/transformers/compare/v5.2.0...v5.3.0

Changelog: https://github.com/huggingface/transformers/releases/tag/v5.3.0
---
 pkgs/development/python-modules/transformers/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index e3f1050f8f45..96b532d2e57d 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -93,21 +93,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.2.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vus4Y+1QXUNqwBO1ZK0gWd+sJBPwrqWW7O2sn0EBvno=";
+    hash = "sha256-5FzsPIG4dFTR2WgcZbdmVwwwY9Dkqu5aprl5uIIalD0=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "typer-slim" "typer"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
