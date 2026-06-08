From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: enable strictDeps
Date: Mon, 08 Jun 2026 02:12:50 +0000
Message-ID: <529355.patch.0a8b91bf6acf@nixpkgs.nixlore.dev>
In-Reply-To: <529355@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355/commits/0a8b91bf6acf966191f80d1ea339a8fbfd6894ff
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes build of Emacs 30 withNS on darwin because now Emacs
checks the correct compiler (clang instead of gcc) for Objective-C.
See https://github.com/NixOS/nixpkgs/pull/529324 for more info.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 47da6df04c9e..cf0bdf44e488 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -238,6 +238,8 @@ stdenv.mkDerivation (finalAttrs: {
     ""
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -246,7 +248,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals srcRepo [
     autoreconfHook
   ]
-  ++ lib.optionals (withPgtk || withX && (withGTK3 || withXwidgets)) [ wrapGAppsHook3 ];
+  ++ lib.optionals (withPgtk || withX && (withGTK3 || withXwidgets)) [ wrapGAppsHook3 ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ sigtool ];
 
   buildInputs = [
     gnutls
@@ -338,9 +341,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withWebkitgtk [
     webkitgtk_4_1
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    sigtool
-  ]
   ++ lib.optionals withNS [
     librsvg
   ]
