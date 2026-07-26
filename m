From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jug: modernize
Date: Sun, 26 Jul 2026 19:10:37 +0000
Message-ID: <546035.patch.d1fa8e685df0@nixpkgs.nixlore.dev>
In-Reply-To: <546035@nixpkgs.nixlore.dev>
References: <546035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546035/commits/d1fa8e685df0130106f6c9c801725edf18073292
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/jug/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jug/default.nix b/pkgs/development/python-modules/jug/default.nix
index 309d0b83cbf2..8dd117848790 100644
--- a/pkgs/development/python-modules/jug/default.nix
+++ b/pkgs/development/python-modules/jug/default.nix
@@ -10,15 +10,17 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jug";
   version = "2.5.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "luispedro";
     repo = "jug";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-YjBhA+yEdMQ/4yYf25kkXwbvw+ta9Nb4CX8Rnr0du6k=";
   };
 
@@ -38,8 +40,9 @@ buildPythonPackage rec {
   meta = {
     description = "Task-Based Parallelization Framework";
     homepage = "https://jug.readthedocs.io/";
-    changelog = "https://github.com/luispedro/jug/blob/v${version}/ChangeLog";
+    downloadPage = "https://github.com/luispedro/jug";
+    changelog = "https://github.com/luispedro/jug/blob/v${finalAttrs.version}/ChangeLog";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luispedro ];
   };
-}
+})
