From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna-dashboard: 0.20.0 -> 0.21.0
Date: Thu, 10 Sep 2026 09:14:15 +0000
Message-ID: <561858.patch.b19fb119ecf1@nixpkgs.nixlore.dev>
In-Reply-To: <561858@nixpkgs.nixlore.dev>
References: <561858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561858/commits/b19fb119ecf141c2a815671f8e96aec834bb131c
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes the missing bundle.js.

Closes #441996
---
 .../optuna-dashboard/default.nix              | 50 ++++++++++++++++---
 1 file changed, 43 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
index 4dbf8e444aa7..850bbcb43d47 100644
--- a/pkgs/development/python-modules/optuna-dashboard/default.nix
+++ b/pkgs/development/python-modules/optuna-dashboard/default.nix
@@ -23,18 +23,24 @@
   setuptools,
   streamlit,
   tqdm,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_11,
+  pnpmConfigHook,
 }:
-
-buildPythonPackage rec {
+let
+  pnpm = pnpm_11;
+in
+buildPythonPackage (finalAttrs: {
   pname = "optuna-dashboard";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "optuna";
     repo = "optuna-dashboard";
-    tag = "v${version}";
-    hash = "sha256-pg1R8tZjfLDDzDWiLRmaU1a1mKDzeZliPC2X0UV+xEw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NRUR35RiGR+c53s8Un7KE2aeCWhTk6oXoK3ckyE175g=";
   };
 
   dependencies = [
@@ -50,6 +56,36 @@ buildPythonPackage rec {
     tqdm
   ];
 
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  pnpmWorkspaces = [
+    "@optuna/types"
+    "@optuna/storage"
+    "@optuna/react"
+    "@optuna/optuna-dashboard"
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-tMqF4tyk6Tyb5eN777B4dAwJSmzkVKfkYY43WELR24g=";
+  };
+
+  preBuild = ''
+    pnpm --filter=@optuna/types build
+
+    pnpm --filter=@optuna/storage build
+
+    pnpm --filter=@optuna/react build
+
+    pnpm --filter=@optuna/optuna-dashboard build:prd
+  '';
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
@@ -87,9 +123,9 @@ buildPythonPackage rec {
   meta = {
     description = "Real-time Web Dashboard for Optuna";
     homepage = "https://github.com/optuna/optuna-dashboard";
-    changelog = "https://github.com/optuna/optuna-dashboard/releases/tag/${src.tag}";
+    changelog = "https://github.com/optuna/optuna-dashboard/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jherland ];
     mainProgram = "optuna-dashboard";
   };
-}
+})
