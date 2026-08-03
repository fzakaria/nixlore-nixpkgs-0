From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysbd: modernize, enable tests
Date: Mon, 03 Aug 2026 01:57:36 +0000
Message-ID: <548640.patch.e188f6e03633@nixpkgs.nixlore.dev>
In-Reply-To: <548640@nixpkgs.nixlore.dev>
References: <548640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548640/commits/e188f6e036338f1c920c1d6ad2f25389586a54cb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pysbd/default.nix          | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pysbd/default.nix b/pkgs/development/python-modules/pysbd/default.nix
index 09e666419918..3458d04ecb77 100644
--- a/pkgs/development/python-modules/pysbd/default.nix
+++ b/pkgs/development/python-modules/pysbd/default.nix
@@ -2,30 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
   tqdm,
   spacy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysbd";
   version = "0.3.4";
-  format = "setuptools";
+  pyproject = true;
+
+  __structuredAttrs = true;
 
   # provides no sdist on pypi
   src = fetchFromGitHub {
     owner = "nipunsadvilkar";
     repo = "pySBD";
-    rev = "v${version}";
-    sha256 = "12p7qm237z56hw4zr03n8rycgfymhki2m9c4w3ib0mvqq122a5dp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-txUlRMB4V7Di4ISlKuKE1bvHfEZ2gPwJh6b8M0TF54o=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
-    tqdm
+    pytestCheckHook
     spacy
+    tqdm
   ];
 
-  doCheck = false; # requires pyconll and blingfire
-
   pythonImportsCheck = [ "pysbd" ];
 
   meta = {
@@ -34,4 +41,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     teams = [ lib.teams.tts ];
   };
-}
+})
