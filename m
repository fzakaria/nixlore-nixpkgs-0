From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pypaperless: use finalAttrs
Date: Mon, 27 Jul 2026 19:41:24 +0000
Message-ID: <546404.patch.294e09aafd06@nixpkgs.nixlore.dev>
In-Reply-To: <546404@nixpkgs.nixlore.dev>
References: <546404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546404/commits/294e09aafd0692c9107785006faedaab402920b9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypaperless/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pypaperless/default.nix b/pkgs/development/python-modules/pypaperless/default.nix
index 82ff6e1c7ecd..40fa1cc01c05 100644
--- a/pkgs/development/python-modules/pypaperless/default.nix
+++ b/pkgs/development/python-modules/pypaperless/default.nix
@@ -12,7 +12,7 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pypaperless";
   version = "5.2.3";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tb1337";
     repo = "paperless-api";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-G40x/3bb3h49eynwYCoJPeBLmX1Ty+mq3AGQoBAiZOA=";
   };
 
@@ -45,10 +45,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/tb1337/paperless-api/releases/tag/${src.tag}";
+    changelog = "https://github.com/tb1337/paperless-api/releases/tag/${finalAttrs.src.tag}";
     description = "Little api client for paperless(-ngx)";
     homepage = "https://github.com/tb1337/paperless-api";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
