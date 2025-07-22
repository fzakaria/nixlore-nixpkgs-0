From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.setuptoolsCheckHook: move to aliases
Date: Tue, 22 Jul 2025 06:28:19 +0000
Message-ID: <427365.patch.91e131cd0d2a@nixpkgs.nixlore.dev>
In-Reply-To: <427365@nixpkgs.nixlore.dev>
References: <427365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427365/commits/91e131cd0d2a8dbfd0453f6e6b3a1ea311c07059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had already been removed and should be an alias now.

(cherry picked from commit 38002286d7dbe776070fb9b5a5c2000c9932d06c)
---
 pkgs/development/interpreters/python/hooks/default.nix | 2 --
 pkgs/top-level/python-aliases.nix                      | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d80013fa212d..0a211850b2f4 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -422,8 +422,6 @@ in
     } ./setuptools-build-hook.sh
   ) { };
 
-  setuptoolsCheckHook = throw "The setuptoolsCheckHook has been removed, since the test command has been removed in setuptools 72.0";
-
   setuptoolsRustBuildHook = callPackage (
     { makePythonHook, setuptools-rust }:
     makePythonHook {
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c05e96f56a00..bc93e38493d3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -707,6 +707,7 @@ mapAliases ({
   sequoia = throw "python3Packages.sequoia was replaced by pysequoia - built from a dedicated repository, with a new API."; # added 2023-06-24
   setuptools_dso = setuptools-dso; # added 2024-03-03
   setuptools_scm = setuptools-scm; # added 2021-06-03
+  setuptoolsCheckHook = throw "The setuptoolsCheckHook has been removed, since the test command has been removed in setuptools 72.0."; # added 2024-08-06
   setuptoolsTrial = setuptools-trial; # added 2023-11-11
   sharkiqpy = sharkiq; # added 2022-05-21
   shouldbe = throw "shouldbe was removed, because it was disabled on all python version since 3.8 and last updated in 2019."; # added 2024-05-12
