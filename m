From: "sdupouy" <dupouy.mp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kanata-config-aekeynox: 0.2.0 -> 0.4.0
Date: Sat, 17 Oct 2026 20:46:09 +0000
Message-ID: <575397.patch.f94ac593127e@nixpkgs.nixlore.dev>
In-Reply-To: <575397@nixpkgs.nixlore.dev>
References: <575397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575397/commits/f94ac593127ede741214274297e0f943e7d1ff5d
X-GitHub-Login: severindupouy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2611.section.md          |  4 ++++
 .../ka/kanata-config-aekeynox/package.nix     | 22 ++++++++++++-------
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7fb9fd8bf314..1f9ddf0abce6 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -34,6 +34,10 @@
 
 - `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
 
+- `arsenik` has been renamed to `kanata-config-aekeynox` and updated to 0.4.0, following the upstream repository.
+  The configuration files moved from `share/arsenik/` to `share/kanata-config-aekeynox/` and follow the upstream file layout;
+  kanata configurations that include them directly must be updated. See upstream's [`kanata.kbd`](https://github.com/OneDeadKey/kanata-config-aekeynox/blob/main/kanata.kbd).
+
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
   - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
   - The Zipkin tracing exporter has been removed; use OTLP.
diff --git a/pkgs/by-name/ka/kanata-config-aekeynox/package.nix b/pkgs/by-name/ka/kanata-config-aekeynox/package.nix
index f68f084a9ba0..b3e477f6747d 100644
--- a/pkgs/by-name/ka/kanata-config-aekeynox/package.nix
+++ b/pkgs/by-name/ka/kanata-config-aekeynox/package.nix
@@ -2,17 +2,18 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kanata-config-aekeynox";
-  version = "0.2.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "OneDeadKey";
-    repo = "arsenik";
+    repo = "kanata-config-aekeynox";
     tag = finalAttrs.version;
-    hash = "sha256-qY+SRWvZoy3iwsoZbzN5+TVWNIe3WWXkUGu/9MT20AU=";
+    hash = "sha256-P2Ogi5xyRCzLEtf0UwTDX2BfTmoJRFz+JI32ONcjeVA=";
   };
 
   dontConfigure = true;
@@ -24,17 +25,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share
-    cp -r kanata $out/share/arsenik
+    mkdir -p $out/share/kanata-config-aekeynox
+    cp -r defcfg defsrc deflayer defalias $out/share/kanata-config-aekeynox
 
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "33-key layout that works with all keyboards";
-    homepage = "https://github.com/OneDeadKey/arsenik";
+    description = "Kanata implementation of the Arsenik keymap";
+    homepage = "https://github.com/OneDeadKey/kanata-config-aekeynox";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ nim65s ];
+    maintainers = with lib.maintainers; [
+      nim65s
+      severindupouy
+    ];
     platforms = lib.platforms.all;
   };
 })
