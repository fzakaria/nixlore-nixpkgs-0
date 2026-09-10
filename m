From: "stamnostomp" <stamno@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] proton-vpn: 4.16.5 -> 4.18.1
Date: Thu, 10 Sep 2026 19:31:50 +0000
Message-ID: <561981.patch.265eb7d510bd@nixpkgs.nixlore.dev>
In-Reply-To: <561981@nixpkgs.nixlore.dev>
References: <561981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561981/commits/265eb7d510bd3dc2e9803b82e9ee3e35732c3dd6
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ProtonVPN/proton-vpn-gtk-app/blob/stable/versions.yml

Build fixes:
- add gettext to nativeBuildInputs to compile .po translation files
- drop now-unused proton-vpn-local-agent dependency
- disable tests/unit/demo which segfaults when creating GTK demo screens in headless builds

Assisted-by: opencode big-pickle
---
 pkgs/by-name/pr/proton-vpn/linux.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 48ff8f371143..7bd72e072c69 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -3,6 +3,7 @@
   meta,
   python3Packages,
   fetchFromGitHub,
+  gettext,
   gobject-introspection,
   libappindicator,
   libayatana-appindicator,
@@ -14,17 +15,19 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn";
-  version = "4.16.5";
+  version = "4.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wClBUF5bz+bVt9w7LQGfU3mKnEtgax8GXnGNyH2/obU=";
+    hash = "sha256-2RP1BrqmiCavi2P1qFHnW2fEHA66GzHqw3G6EWxnnxs=";
   };
 
   nativeBuildInputs = [
+    # Compiles the application's .po translation files
+    gettext
     # Needed for the NM namespace
     gobject-introspection
     wrapGAppsHook4
@@ -50,7 +53,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     proton-core
     proton-keyring-linux
     proton-vpn-api-core
-    proton-vpn-local-agent
     pycairo
     pygobject3
   ];
@@ -83,6 +85,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   disabledTestPaths = [
+    # Segmentation fault while creating GTK demo screens in a headless build
+    "tests/unit/demo"
     # Segmentation fault during widgets tests
     "tests/unit/widgets"
     # Segmentation fault during GObject signal test
