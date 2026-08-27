From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.opensimplex: use finalAttrs
Date: Thu, 27 Aug 2026 21:05:24 +0000
Message-ID: <557165.patch.d2a090e80249@nixpkgs.nixlore.dev>
In-Reply-To: <557165@nixpkgs.nixlore.dev>
References: <557165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557165/commits/d2a090e802492b8db85531101e651cc4f59914ec
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensimplex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
index 880c22bbb4c3..51aa61ab6e7e 100644
--- a/pkgs/development/python-modules/opensimplex/default.nix
+++ b/pkgs/development/python-modules/opensimplex/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "opensimplex";
   version = "0.4.5.1";
   format = "setuptools";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     domain = "code.larus.se";
     owner = "lmas";
     repo = "opensimplex";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     forceFetchGit = true;
     sha256 = "sha256-pM/vazhFfMip4G31Zj6jv02lEGVYymYCpCVz6sGBwVw=";
   };
@@ -38,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilytrau ];
   };
-}
+})
