From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pelican-panel: add enablePlugins option
Date: Tue, 01 Dec 2026 14:56:41 +0000
Message-ID: <596136.patch.5b0b57ea434a@nixpkgs.nixlore.dev>
In-Reply-To: <596136@nixpkgs.nixlore.dev>
References: <596136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596136/commits/5b0b57ea434a1c9af8e63cfc9ffd2108df143eec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1578546ba8dd97657bb2af2395d9426ef63b7915)
---
 nixos/modules/services/misc/pelican-panel.md | 11 +++++++++++
 pkgs/by-name/pe/pelican-panel/package.nix    |  7 +++----
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
index d46d7cdb3f2b..f35d36424f26 100644
--- a/nixos/modules/services/misc/pelican-panel.md
+++ b/nixos/modules/services/misc/pelican-panel.md
@@ -7,6 +7,17 @@ Read the [official docs](https://pelican.dev/docs/panel/getting-started) before
 
 ::: {.note}
 Pelican Panel plugins are currently not supported on NixOS.
+
+This is because while some plugins work out of the box, some require a manual panel restart, and others do not function at all.
+If you want to use them (regardless of the risk that they may break something) you can enable them by setting [](#opt-services.pelican-panel.package) to the following:
+```nix
+{ pkgs, ... }:
+{
+  services.pelican-panel = {
+    package = pkgs.pelican-panel.override { enablePlugins = true; };
+  };
+}
+```
 :::
 
 ## Basic Usage {#module-pelican-panel-basic-usage}
diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index 8c6fb02c12a2..057655b13289 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -10,6 +10,7 @@
   yarnConfigHook,
   nix-update-script,
   dataDir ? "/var/lib/pelican-panel",
+  enablePlugins ? false,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}";
@@ -44,10 +45,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     vendorHash = "sha256-dljZJ800563NHufyXrJfD/TLGRtyVrc0LYQp1Cr7eRY=";
   };
 
-  patches = [
-    # Disable plugin page until support was added in NixOS module
-    ./disable-plugin-page.patch
-  ];
+  # Disable plugin page until support is added in NixOS module
+  patches = lib.optional (!enablePlugins) ./disable-plugin-page.patch;
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
