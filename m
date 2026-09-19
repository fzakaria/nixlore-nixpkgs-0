From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-xbox: migrate to finalAttrs
Date: Sat, 19 Sep 2026 08:36:34 +0000
Message-ID: <564832.patch.a68c60dcd976@nixpkgs.nixlore.dev>
In-Reply-To: <564832@nixpkgs.nixlore.dev>
References: <564832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564832/commits/a68c60dcd9768a29169279704f4e37a07ca0653b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xbox/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-xbox/default.nix b/pkgs/development/python-modules/python-xbox/default.nix
index f3fe7d1bec15..02afea22246a 100644
--- a/pkgs/development/python-modules/python-xbox/default.nix
+++ b/pkgs/development/python-modules/python-xbox/default.nix
@@ -15,7 +15,7 @@
   respx,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-xbox";
   version = "0.3.0";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "python-xbox";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Aw6EdGkKDEb75mAPZm+z4V1Y4sCNGIxbOmSE9tv1YFY=";
   };
 
@@ -59,10 +59,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/tr4nt0r/python-xbox/releases/tag/${src.tag}";
+    changelog = "https://github.com/tr4nt0r/python-xbox/releases/tag/${finalAttrs.src.tag}";
     description = "Library to authenticate with Xbox Network and use their API";
     homepage = "https://github.com/tr4nt0r/python-xbox";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
