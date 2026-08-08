From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.htmlgen: use finalAttrs, __structuredAttrs
Date: Sat, 08 Aug 2026 20:12:31 +0000
Message-ID: <550586.patch.1142b4cbad8f@nixpkgs.nixlore.dev>
In-Reply-To: <550586@nixpkgs.nixlore.dev>
References: <550586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550586/commits/1142b4cbad8f18bf12ba4499c069b1628c10722c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmlgen/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/htmlgen/default.nix b/pkgs/development/python-modules/htmlgen/default.nix
index 255f5674328f..06dd10d30eb5 100644
--- a/pkgs/development/python-modules/htmlgen/default.nix
+++ b/pkgs/development/python-modules/htmlgen/default.nix
@@ -13,15 +13,17 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "htmlgen";
   version = "2.0.0";
+
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "srittau";
     repo = "python-htmlgen";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RmJKaaTB+xvsJ+9jM21ZUNVTlr7ebPW785A8OXrpDoY=";
   };
 
@@ -52,8 +54,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python HTML 5 Generator";
     homepage = "https://github.com/srittau/python-htmlgen";
-    changelog = "https://github.com/srittau/python-htmlgen/blob/v${version}/NEWS.md";
+    changelog = "https://github.com/srittau/python-htmlgen/blob/v${finalAttrs.version}/NEWS.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
