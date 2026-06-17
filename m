From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] onionshare: 2.6.3 -> 2.6.4
Date: Wed, 17 Jun 2026 02:20:25 +0000
Message-ID: <532521.patch.3c7eb888cd87@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/3c7eb888cd87ed9d8a8b2889267d1a65da47d7b8
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onionshare/onionshare/compare/v2.6.3...v2.6.4

Changelog: https://github.com/onionshare/onionshare/releases/tag/v2.6.4
(cherry picked from commit aeaabce790c1219d1a28cbb7ed20212bd28adc19)
---
 pkgs/by-name/on/onionshare/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionshare/package.nix b/pkgs/by-name/on/onionshare/package.nix
index 56603f187137..6358a382c86a 100644
--- a/pkgs/by-name/on/onionshare/package.nix
+++ b/pkgs/by-name/on/onionshare/package.nix
@@ -18,14 +18,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onionshare-cli";
-  version = "2.6.3";
+  version = "2.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onionshare";
     repo = "onionshare";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DY5rSHkmiqLIa49gcbq7VfcMM1AMFTJ5FPQtS2kR2Zs=";
+    hash = "sha256-VkfS9coUIejRAcu+/e6jjh+eknd56fA3NpFwikd5n9c=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
@@ -49,6 +49,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
+  pythonRemoveDeps = [
+    "pkgconfig"
+  ];
+
   dependencies =
     with python3Packages;
     [
