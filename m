From: "TANIGUCHI Masaya" <ta2gch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] emacs: remove apple-sdk for buildInputs
Date: Tue, 19 Aug 2025 09:09:53 +0000
Message-ID: <434941.patch.da0430e57fc1@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941/commits/da0430e57fc1af16fd1ea23ad3dc749da4d4c18a
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/make-emacs.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index a13e45463d6f..f97dba62e80c 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -347,16 +347,9 @@ mkDerivation (finalAttrs: {
   ++ lib.optionals withXinput2 [
     libXi
   ]
-  ++ lib.optionals withXwidgets (
-    if stdenv.hostPlatform.isDarwin then
-      [
-        apple-sdk # apple-sdk includes webkit for --with-xwidgets
-      ]
-    else
-      [
-        webkitgtk_4_0
-      ]
-  )
+  ++ lib.optionals (withXwidgets && !stdenv.hostPlatform.isDarwin) [
+    webkitgtk_4_0
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     sigtool
   ]
