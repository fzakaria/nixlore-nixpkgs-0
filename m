From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdm-backend: move hg tests to mercurial.passthru.tests
Date: Sat, 05 Dec 2026 21:14:54 +0000
Message-ID: <598106.patch.450a921c5109@nixpkgs.nixlore.dev>
In-Reply-To: <598106@nixpkgs.nixlore.dev>
References: <598106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598106/commits/450a921c5109e55e5e2b129cbd2011712e8a1b41
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves the mercurial-related tests of pdm-backend to the passthru
tests of the mercurial package, to avoid mercurial package updates
cascading into mass rebuilds (~8k packages each time).

Github: see issue https://github.com/NixOS/nixpkgs/issues/597980
---
 pkgs/by-name/me/mercurial/package.nix                   | 5 +++++
 pkgs/development/python-modules/pdm-backend/default.nix | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 248f20189a01..86a268adb70e 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -287,6 +287,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       {
         mercurial-tests = makeTests { flags = "--with-hg=$MERCURIAL_BASE/bin/hg"; };
         withExtensions = finalAttrs.passthru.withExtensions (pm: [ pm.hg-evolve ]);
+
+        # consumer packages hg tests, left out of their own builds to avoid cascading mass rebuilds
+        pdm-backend = python3Packages.pdm-backend.overridePythonAttrs (old: {
+          nativeCheckInputs = old.nativeCheckInputs ++ [ finalAttrs.finalPackage ];
+        });
       };
   };
 
diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index e05e476aec13..6df91d587d34 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -6,7 +6,6 @@
   # tests
   editables,
   gitMinimal,
-  mercurial,
   pytestCheckHook,
   setuptools,
 }:
@@ -30,7 +29,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     editables
     gitMinimal
-    mercurial
+    #mercurial  # tested through mercurial.passthru.tests.pdm-backend instead
     pytestCheckHook
     setuptools
   ];
