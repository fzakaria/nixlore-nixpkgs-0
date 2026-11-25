From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.actron-neo-api: use finalAttrs
Date: Wed, 25 Nov 2026 14:58:17 +0000
Message-ID: <593120.patch.8bd370978daf@nixpkgs.nixlore.dev>
In-Reply-To: <593120@nixpkgs.nixlore.dev>
References: <593120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593120/commits/8bd370978daf23e525c8b70442324ee4aa162531
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/actron-neo-api/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/actron-neo-api/default.nix b/pkgs/development/python-modules/actron-neo-api/default.nix
index fdf31d094f52..57782bdd2f7f 100644
--- a/pkgs/development/python-modules/actron-neo-api/default.nix
+++ b/pkgs/development/python-modules/actron-neo-api/default.nix
@@ -11,7 +11,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "actron-neo-api";
   version = "0.5.17";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kclif9";
     repo = "actronneoapi";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-H4pT6gQXsjuM3fTQ1VUvg9HpZwlaAH+sTth2l2fE4yo=";
   };
 
@@ -42,10 +42,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/kclif9/actronneoapi/releases/tag/${src.tag}";
+    changelog = "https://github.com/kclif9/actronneoapi/releases/tag/${finalAttrs.src.tag}";
     description = "Communicate with Actron Air systems via the Actron Neo API";
     homepage = "https://github.com/kclif9/actronneoapi";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
