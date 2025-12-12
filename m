From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildPython*: rename override param in makeOverridablePythonPackage
Date: Fri, 12 Dec 2025 17:09:49 +0000
Message-ID: <470197.patch.a4c361c471df@nixpkgs.nixlore.dev>
In-Reply-To: <470197@nixpkgs.nixlore.dev>
References: <470197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470197/commits/a4c361c471df10c710746070747ee751db8beaf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fdrv` → `newArgs`; the parameter is not a derivation, so fdrv is
confusing.

(cherry picked from commit 37655d3b3646c5f4357b643a232c8217fa587ac0)
---
 pkgs/development/interpreters/python/python-packages-base.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 97ec3f5076f2..ff0699365ef3 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -38,7 +38,9 @@ let
     // {
       # Support overriding `f` itself, e.g. `buildPythonPackage.override { }`.
       # Ensure `makeOverridablePythonPackage` is applied to the result.
-      override = lib.mirrorFunctionArgs f.override (fdrv: makeOverridablePythonPackage (f.override fdrv));
+      override = lib.mirrorFunctionArgs f.override (
+        newArgs: makeOverridablePythonPackage (f.override newArgs)
+      );
     };
 
   overrideStdenvCompat =
