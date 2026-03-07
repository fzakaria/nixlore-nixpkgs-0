From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydo: 0.27.0 -> 0.30.0
Date: Sat, 07 Mar 2026 11:08:32 +0000
Message-ID: <497519.patch.0c4c842ae81e@nixpkgs.nixlore.dev>
In-Reply-To: <497519@nixpkgs.nixlore.dev>
References: <497519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497519/commits/0c4c842ae81ef4aa2a537a9db714d3e511cda95e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydo/default.nix            | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pydo/default.nix b/pkgs/development/python-modules/pydo/default.nix
index 24e51eb5e74d..41f5447d3a56 100644
--- a/pkgs/development/python-modules/pydo/default.nix
+++ b/pkgs/development/python-modules/pydo/default.nix
@@ -2,27 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   azure-core,
   azure-identity,
   isodate,
   msrest,
+
+  # tests
   aioresponses,
   pytest-asyncio,
   pytestCheckHook,
   responses,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydo";
-  version = "0.27.0";
+  version = "0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "digitalocean";
     repo = "pydo";
-    tag = "v${version}";
-    hash = "sha256-2vJ/yOOJuil1oFWIYU2yV29RG/j92kpz0ubmJpyzS4U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tLw34aQ9gmKSQ/cy3Rz3eKqaw/Kv4lgS1saMYMCHPxo=";
   };
 
   build-system = [ poetry-core ];
@@ -52,9 +58,9 @@ buildPythonPackage rec {
   meta = {
     description = "Official DigitalOcean Client based on the DO OpenAPIv3 specification";
     homepage = "https://github.com/digitalocean/pydo";
-    changelog = "https://github.com/digitalocean/pydo/releases/tag/v${version}";
+    changelog = "https://github.com/digitalocean/pydo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
-}
+})
