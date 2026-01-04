From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/69] python3Packages.kicadcliwrapper: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:09 +0000
Message-ID: <476981.patch.191023e7d759@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/191023e7d759492544b73bea4c42621d5e9b8842
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kicadcliwrapper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kicadcliwrapper/default.nix b/pkgs/development/python-modules/kicadcliwrapper/default.nix
index c7f6d5b341e8..32cbdb773c4d 100644
--- a/pkgs/development/python-modules/kicadcliwrapper/default.nix
+++ b/pkgs/development/python-modules/kicadcliwrapper/default.nix
@@ -9,7 +9,7 @@
   kicad,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kicadcliwrapper";
   version = "1.1.1";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "kicadcliwrapper";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-s1j0k6SvZiIHu8PKGTR+GaYUZIlFq5TKYuxoCsvsvUY=";
   };
 
@@ -52,4 +52,4 @@ buildPythonPackage rec {
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
