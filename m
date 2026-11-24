From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tomlkit: 0.15.2 -> 0.15.3
Date: Tue, 24 Nov 2026 19:52:25 +0000
Message-ID: <592690.patch.79e0f1b392dd@nixpkgs.nixlore.dev>
In-Reply-To: <592690@nixpkgs.nixlore.dev>
References: <592690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592690/commits/79e0f1b392dd02dd3970a10ca91007e5ad15bd71
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-poetry/tomlkit/blob/0.15.3/CHANGELOG.md
---
 pkgs/development/python-modules/tomlkit/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index 69833309102f..d02e115ba047 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -12,18 +12,17 @@
 
   # passthru.tests
   remarshal,
-  tomlkit,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "tomlkit";
-  version = "0.15.2";
+  version = "0.15.3";
   pyproject = true;
 
-  # github fetcher causes infinite recursion via gtk-doc
+  # github fetcher with `fetchSubmodules = true` causes infinite recursion via gtk-doc
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-g+MnVbodINk0C9Bp7pfp9iMrojRrY//LpCXeAffjJ6Y=";
+    hash = "sha256-s8MCDsGkvUadEuMftNqTjn9rp1jNvsP9kEfbYxIOr4E=";
   };
 
   build-system = [ poetry-core ];
@@ -39,7 +38,7 @@ buildPythonPackage (finalAttrs: {
 
   passthru.tests = {
     inherit remarshal;
-    pytest = tomlkit.overrideAttrs { doCheck = true; };
+    pytest = finalAttrs.finalPackage.overrideAttrs { doInstallCheck = true; };
   };
 
   meta = {
