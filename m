From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequeler: 0.9.0 -> 0.9.1
Date: Tue, 24 Nov 2026 04:32:53 +0000
Message-ID: <592422.patch.8f4111c333ba@nixpkgs.nixlore.dev>
In-Reply-To: <592422@nixpkgs.nixlore.dev>
References: <592422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592422/commits/8f4111c333ba8eae5f6063d0338c6d821be720fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ellie-commons/sequeler/compare/v0.9.0...v0.9.1
---
 pkgs/by-name/se/sequeler/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequeler/package.nix b/pkgs/by-name/se/sequeler/package.nix
index dcc580a8720c..7c5c9dd64612 100644
--- a/pkgs/by-name/se/sequeler/package.nix
+++ b/pkgs/by-name/se/sequeler/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sequeler";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "ellie-commons";
     repo = "sequeler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dFmR5SfzT/1UVwcnB3Y3kB1h0DapwN/2/KQAHiMpk/8=";
+    hash = "sha256-woZkQP28+SloWSkLhtlvkR3RpJE0iGT64cXAfM3JsEI=";
   };
 
   nativeBuildInputs = [
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     glib
     pantheon.granite
+    pantheon.elementary-icon-theme
     libgee
     sqlGda
     gtksourceview4
@@ -61,6 +62,24 @@ stdenv.mkDerivation (finalAttrs: {
     libssh2
   ];
 
+  postPatch = ''
+    # Avoid flatpak-specific theme setting.
+    # https://github.com/ellie-commons/sequeler/pull/436#discussion_r2649202543
+    # https://github.com/elementary/flatpak-platform/blob/9.1.0/io.elementary.Sdk.json.in#L229
+    substituteInPlace src/Application.vala --replace-fail \
+      'gtk_settings.gtk_theme_name = "elementary"' \
+      'gtk_settings.gtk_theme_name = "io.elementary.stylesheet.blueberry"'
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # The GTK theme is hardcoded.
+      --prefix XDG_DATA_DIRS : "${pantheon.elementary-gtk-theme}/share"
+      # The icon theme is hardcoded.
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
+    )
+  '';
+
   passthru = {
     updateScript = gitUpdater {
       # Upstream frequently tags these to fix flatpak builds, which are mostly irrelevant to us.
