From: "TANIGUCHI Masaya" <ta2gch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] emacs: enable xwidgets support on Darwin
Date: Tue, 19 Aug 2025 09:09:52 +0000
Message-ID: <434941.patch.2efdabb157ef@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941/commits/2efdabb157ef0146f1f98fa9f91089f6ee2e5dcf
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove Darwin exclusion from withXwidgets condition
- Use apple-sdk webkit instead of webkitgtk_4_0 on Darwin
- Add comment explaining Apple SDK webkit compatibility
---
 .../applications/editors/emacs/make-emacs.nix | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index e088d9610b70..a13e45463d6f 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -96,10 +96,9 @@
   withX ? !(stdenv.hostPlatform.isDarwin || noGui || withPgtk),
   withXinput2 ? withX,
   withXwidgets ?
-    !stdenv.hostPlatform.isDarwin
-    && !noGui
-    && (withGTK3 || withPgtk)
-    && (lib.versionOlder version "30"), # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
+    !noGui && (withGTK3 || withPgtk) && (stdenv.hostPlatform.isDarwin || lib.versionOlder version "30"),
+  # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
+  # XXX: webkit of apple-sdk is complatible with emacs
   withSmallJaDic ? false,
   withCompressInstall ? true,
 
@@ -348,9 +347,16 @@ mkDerivation (finalAttrs: {
   ++ lib.optionals withXinput2 [
     libXi
   ]
-  ++ lib.optionals withXwidgets [
-    webkitgtk_4_0
-  ]
+  ++ lib.optionals withXwidgets (
+    if stdenv.hostPlatform.isDarwin then
+      [
+        apple-sdk # apple-sdk includes webkit for --with-xwidgets
+      ]
+    else
+      [
+        webkitgtk_4_0
+      ]
+  )
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     sigtool
   ]
