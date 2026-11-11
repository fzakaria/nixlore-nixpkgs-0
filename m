From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bbedit: add updateScript
Date: Wed, 11 Nov 2026 19:52:11 +0000
Message-ID: <586882.patch.fff1c3abb158@nixpkgs.nixlore.dev>
In-Reply-To: <586882@nixpkgs.nixlore.dev>
References: <586882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586882/commits/fff1c3abb1588a4f3bbc84fcf86790da5c279370
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bb/bbedit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
index a406c053dfb4..ed1faf458742 100644
--- a/pkgs/by-name/bb/bbedit/package.nix
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   _7zz,
+  directoryListingUpdater,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -30,6 +31,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # app bundle may be messed up by standard fixup
   dontFixup = true;
 
+  passthru.updateScript = directoryListingUpdater {
+    # must match the DMG filename prefix (case-sensitive)
+    pname = "BBEdit";
+    url = "https://www.barebones.com/products/bbedit/download.html";
+  };
+
   meta = {
     description = "Powerful and full-featured professional HTML and text editor for macOS";
     homepage = "https://www.barebones.com/products/bbedit/";
