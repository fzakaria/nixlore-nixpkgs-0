From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matplotlib: fix build
Date: Fri, 19 Jun 2026 18:26:56 +0000
Message-ID: <533378.patch.3f1f18f34a96@nixpkgs.nixlore.dev>
In-Reply-To: <533378@nixpkgs.nixlore.dev>
References: <533378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533378/commits/3f1f18f34a96880bc6775778b9e5fbbcb3a15549
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had ended up duplicated, and failed the second time.  Bad merge?
---
 pkgs/development/python-modules/matplotlib/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index c7fb77d7912e..2f11fd9a0d65 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -98,9 +98,6 @@ buildPythonPackage (finalAttrs: {
         --replace-fail "setuptools_scm>=7,<10" setuptools_scm
 
       patchShebangs tools
-
-      substituteInPlace pyproject.toml \
-        --replace-fail "setuptools_scm>=7,<10" "setuptools_scm"
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux && interactive) ''
       # fix paths to libraries in dlopen calls (headless detection)
