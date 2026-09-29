From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyosoenergyapi: migrate to finalAttrs
Date: Tue, 29 Sep 2026 09:56:39 +0000
Message-ID: <568200.patch.7c372006272c@nixpkgs.nixlore.dev>
In-Reply-To: <568200@nixpkgs.nixlore.dev>
References: <568200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568200/commits/7c372006272c29522c7d3ff74f5ae9410f6fa3e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyosoenergyapi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyosoenergyapi/default.nix b/pkgs/development/python-modules/pyosoenergyapi/default.nix
index 243c3abb483d..9d0a174d48ca 100644
--- a/pkgs/development/python-modules/pyosoenergyapi/default.nix
+++ b/pkgs/development/python-modules/pyosoenergyapi/default.nix
@@ -11,7 +11,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyosoenergyapi";
   version = "1.2.4";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "osohotwateriot";
     repo = "apyosohotwaterapi";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-hpbmiSOLawKVSh7BGV70bRi45HCDKmdxEEhCOdJuIww=";
   };
 
@@ -44,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to interface with the OSO Energy API";
     homepage = "https://github.com/osohotwateriot/apyosohotwaterapi";
-    changelog = "https://github.com/osohotwateriot/apyosohotwaterapi/releases/tag/${version}";
+    changelog = "https://github.com/osohotwateriot/apyosohotwaterapi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
