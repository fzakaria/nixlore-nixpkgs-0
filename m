From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/52] grap: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 16:32:24 +0000
Message-ID: <564645.patch.e458ea6c92d1@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/e458ea6c92d112edaf9086907248e657094e9d4d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grap/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
index d131123dad15..8b315d239987 100644
--- a/pkgs/by-name/gr/grap/package.nix
+++ b/pkgs/by-name/gr/grap/package.nix
@@ -12,7 +12,7 @@
   makeShellWrapper,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "grap";
   version = "1.3.1";
   pyproject = false;
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "QuoSecGmbH";
     repo = "grap";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zLIKoNOdrmTyZkQGRogeKfIRk4kpG0hmeN0519SJbbo=";
   };
 
@@ -42,8 +42,6 @@ python3Packages.buildPythonApplication rec {
   ]
   ++ boost183.all;
 
-  strictDeps = true;
-
   cmakeFlags = [
     "-DPYTHON_SITE_DIR=${placeholder "out"}/${python3Packages.python.sitePackages}"
     "../src"
@@ -83,4 +81,4 @@ python3Packages.buildPythonApplication rec {
     platforms = lib.platforms.linux;
     mainProgram = "grap";
   };
-}
+})
