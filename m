From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytouchline-extended: use finalAttrs
Date: Mon, 01 Jun 2026 22:02:39 +0000
Message-ID: <526899.patch.5f4db23213e2@nixpkgs.nixlore.dev>
In-Reply-To: <526899@nixpkgs.nixlore.dev>
References: <526899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526899/commits/5f4db23213e2e567c1004257c69183a7609873fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytouchline-extended/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index 253d59759187..699625b5682d 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -9,7 +9,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytouchline-extended";
   version = "1.1.2";
   pyproject = true;
@@ -17,13 +17,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-sIrHvC+IkJWgNksgS5lB4IFP37xggVypMLmGjjLlaVQ=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail '$GITHUB_REF_NAME' '${version}'
+      --replace-fail '$GITHUB_REF_NAME' '${finalAttrs.version}'
   '';
 
   build-system = [ setuptools ];
@@ -41,10 +41,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/brondum/pytouchline/releases/tag/${src.tag}";
+    changelog = "https://github.com/brondum/pytouchline/releases/tag/${finalAttrs.src.tag}";
     description = "Roth Touchline interface library";
     homepage = "https://github.com/brondum/pytouchline";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
