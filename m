From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/52] coz: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 16:32:17 +0000
Message-ID: <564645.patch.4ff9160ae3c8@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/4ff9160ae3c88b950c2ff6760f204e2b42cd8f6c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coz/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/coz/package.nix b/pkgs/by-name/co/coz/package.nix
index 715d22aae4ae..a49d36abf21e 100644
--- a/pkgs/by-name/co/coz/package.nix
+++ b/pkgs/by-name/co/coz/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "coz";
   version = "0.2.2";
   pyproject = false; # Built with make
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "plasma-umass";
     repo = "coz";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-tvFXInxjodB0jEgEKgnOGapiVPomBG1hvrhYtG2X5jI=";
   };
 
@@ -36,8 +36,6 @@ python3Packages.buildPythonApplication rec {
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
-  strictDeps = true;
-
   # fix executable includes
   postInstall = ''
     chmod -x $out/include/coz.h
@@ -53,4 +51,4 @@ python3Packages.buildPythonApplication rec {
       aleksana
     ];
   };
-}
+})
