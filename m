From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pyhanko-cli: move `pyyaml` dependency from pyhanko to pyhanko-cli
Date: Fri, 31 Jul 2026 21:48:33 +0000
Message-ID: <547907.patch.329586840f3c@nixpkgs.nixlore.dev>
In-Reply-To: <547907@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907/commits/329586840f3c48faabec901bc2ce3cea60d75144
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packasge.pyhanko doesn't (any longer) need pyyaml, pyhanko-cli
still depends on it. stdenv was not used in pyhanko at all.
---
 pkgs/by-name/py/pyhanko-cli/package.nix             | 1 +
 pkgs/development/python-modules/pyhanko/default.nix | 3 ---
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyhanko-cli/package.nix b/pkgs/by-name/py/pyhanko-cli/package.nix
index fb7da25f9c3a..5150a1b43180 100644
--- a/pkgs/by-name/py/pyhanko-cli/package.nix
+++ b/pkgs/by-name/py/pyhanko-cli/package.nix
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       tzlocal
       pyhanko
       pyhanko-certvalidator
+      pyyaml
       click
       platformdirs
     ]
diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 029e82e07e14..1f579bda97ff 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pyprojectVersionPatchHook,
@@ -14,7 +13,6 @@
   cryptography,
   lxml,
   pyhanko-certvalidator,
-  pyyaml,
   requests,
   tzlocal,
 
@@ -69,7 +67,6 @@ buildPythonPackage (finalAttrs: {
     cryptography
     lxml
     pyhanko-certvalidator
-    pyyaml
     requests
     tzlocal
   ];
