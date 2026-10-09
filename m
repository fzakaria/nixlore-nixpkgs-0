From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/64] python3Packages.colored: use unittestFlags, use finalAttrs
Date: Fri, 09 Oct 2026 10:55:50 +0000
Message-ID: <572090.patch.579d83ffb980@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/579d83ffb9800c8aa5be98f0c24947bc8cfbc9af
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colored/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/colored/default.nix b/pkgs/development/python-modules/colored/default.nix
index 896a3dffc1b8..961acd06aef8 100644
--- a/pkgs/development/python-modules/colored/default.nix
+++ b/pkgs/development/python-modules/colored/default.nix
@@ -6,7 +6,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "colored";
   version = "2.3.2";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "dslackw";
     repo = "colored";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-MnRWb9uQczkwikyorkS77PTpajCG6M/FZibm4ww+xC4=";
   };
 
@@ -22,15 +22,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [ "unittests" ];
+  unittestFlags = [ "--start-directory=unittests" ];
 
   pythonImportsCheck = [ "colored" ];
 
   meta = {
     description = "Simple library for color and formatting to terminal";
     homepage = "https://gitlab.com/dslackw/colored";
-    changelog = "https://gitlab.com/dslackw/colored/-/raw/${version}/CHANGES.md";
+    changelog = "https://gitlab.com/dslackw/colored/-/raw/${finalAttrs.version}/CHANGES.md";
     maintainers = [ ];
     license = lib.licenses.mit;
   };
-}
+})
