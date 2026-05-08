From: "Allen Liao" <wcliaw610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywalfox-native: fix src for version 2.9.0
Date: Fri, 08 May 2026 00:31:28 +0000
Message-ID: <517868.patch.cbf5c3a8359b@nixpkgs.nixlore.dev>
In-Reply-To: <517868@nixpkgs.nixlore.dev>
References: <517868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517868/commits/cbf5c3a8359b7d00f78b9ee68d83fada8d3f1609
X-GitHub-Login: allen-liaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywalfox-native/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
index 254aae3766ce..134313b53dd6 100644
--- a/pkgs/by-name/py/pywalfox-native/package.nix
+++ b/pkgs/by-name/py/pywalfox-native/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   python3,
 }:
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pywalfox-native";
   version = "2.9.0";
   pyproject = true;
@@ -11,8 +11,8 @@ python3.pkgs.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "Frewacom";
     repo = "pywalfox-native";
-    rev = "7ecbbb193e6a7dab424bf3128adfa7e2d0fa6ff9";
-    hash = "sha256-i1DgdYmNVvG+mZiFiBmVHsQnFvfDFOFTGf0GEy81lpE=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8qMDwK4TgMqtGVGUnH3hyoyVlR3cQv28i7O4de+iuqU=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -26,4 +26,4 @@ python3.pkgs.buildPythonApplication {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ tsandrini ];
   };
-}
+})
