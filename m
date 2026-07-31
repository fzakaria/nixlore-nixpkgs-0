From: "dniku" <spinner_eardrum721@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.appindicator: fix gjs runtime path
Date: Fri, 31 Jul 2026 10:05:36 +0000
Message-ID: <547704.patch.85618d692ecf@nixpkgs.nixlore.dev>
In-Reply-To: <547704@nixpkgs.nixlore.dev>
References: <547704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547704/commits/85618d692ecf283b54701a244b80898c28b49a39
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 696cff422607..ab4e2f6c4b4d 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -54,6 +54,14 @@ in
 # the upstream repository's sources.
 super:
 lib.trivial.pipe super [
+  (patchExtension "appindicatorsupport@rgcjonas.gmail.com" (old: {
+    # gjs is not available on GNOME Shell's runtime PATH by default.
+    postPatch = ''
+      substituteInPlace statusNotifierWatcher.js \
+        --replace-fail "['gjs', '-m', busAnalyzer]" "['${lib.getExe gjs}', '-m', busAnalyzer]"
+    '';
+  }))
+
   (patchExtension "apps-menu@gnome-shell-extensions.gcampax.github.com" (old: {
     patches = [
       (replaceVars
