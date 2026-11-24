From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lektricowifi: use finalAttrs
Date: Tue, 24 Nov 2026 23:07:35 +0000
Message-ID: <592728.patch.04ae6292bbe5@nixpkgs.nixlore.dev>
In-Reply-To: <592728@nixpkgs.nixlore.dev>
References: <592728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592728/commits/04ae6292bbe5158f6c39937586f454f31b0c9f5b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lektricowifi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lektricowifi/default.nix b/pkgs/development/python-modules/lektricowifi/default.nix
index 6b7ad067ca10..719301c93897 100644
--- a/pkgs/development/python-modules/lektricowifi/default.nix
+++ b/pkgs/development/python-modules/lektricowifi/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "lektricowifi";
   version = "0.2";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Lektrico";
     repo = "lektricowifi";
-    tag = "v.${version}";
+    tag = "v.${finalAttrs.version}";
     hash = "sha256-lAncBgk0/j35NthaOc9ZMrmRkBtiqELYyPA5Tvju8c8=";
   };
 
@@ -47,4 +47,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
