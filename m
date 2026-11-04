From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: fix closing to the tray
Date: Wed, 04 Nov 2026 12:54:31 +0000
Message-ID: <583181.patch.365179d1f4a2@nixpkgs.nixlore.dev>
In-Reply-To: <583181@nixpkgs.nixlore.dev>
References: <583181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583181/commits/365179d1f4a289a28c1925eb70ee6152097abe65
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the tray changes and regression tests from upstream #23661. Even desktop-v2026.10.3 still awaits runInBackground$ before cancelling close, so a version update alone does not fix the race.

Assisted-by: omp (openai-codex/gpt-6.1-sol)
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 7038b193e2dc..b82873115d85 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -7,6 +7,7 @@
   darwin,
   electron_43,
   fetchFromGitHub,
+  fetchpatch,
   gnome-keyring,
   jq,
   makeDesktopItem,
@@ -44,6 +45,17 @@ buildNpmPackage (finalAttrs: {
     ./set-desktop-proxy-path.patch
     # on linux: don't flip fuses, don't create wrapper script, on darwin: don't try copying safari extensions, don't try re-signing app
     ./skip-afterpack-and-aftersign.patch
+
+    # Cancel close synchronously when running in the background.
+    # Remove once a release includes https://github.com/bitwarden/clients/pull/23661.
+    (fetchpatch {
+      url = "https://github.com/bitwarden/clients/commit/6f1f1ea8d38b1a03783824dc1e6f632ea839ead3.patch";
+      includes = [
+        "apps/desktop/src/main/tray.main.ts"
+        "apps/desktop/src/main/tray.main.spec.ts"
+      ];
+      hash = "sha256-NV4CJdJSjMoJz42Ow7upM2O+XEzK1lh7F5472rZLVrk=";
+    })
   ];
 
   postPatch = ''
