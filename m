From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: allow withXwidgets when on darwin with NS
Date: Wed, 20 Aug 2025 00:11:20 +0000
Message-ID: <435130.patch.fea0fe2ca5bf@nixpkgs.nixlore.dev>
In-Reply-To: <435130@nixpkgs.nixlore.dev>
References: <435130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435130/commits/fea0fe2ca5bfe04272bf8c214a58c48160f4ef2d
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:
1. Modifies the default value of withXwidgets, so that it is true on darwin with NS
2. Modifies the assertion to allow Xwidgets on darwin with NS
3. Only includes webkitgtk when on Linux (macOS bundles WebKit.framework)
---
 pkgs/applications/editors/emacs/make-emacs.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index e088d9610b70..cc815253a9e9 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -96,10 +96,8 @@
   withX ? !(stdenv.hostPlatform.isDarwin || noGui || withPgtk),
   withXinput2 ? withX,
   withXwidgets ?
-    !stdenv.hostPlatform.isDarwin
-    && !noGui
-    && (withGTK3 || withPgtk)
-    && (lib.versionOlder version "30"), # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
+    (stdenv.hostPlatform.isDarwin && withNS)
+    || (!noGui && (withGTK3 || withPgtk) && (lib.versionOlder version "30")), # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
   withSmallJaDic ? false,
   withCompressInstall ? true,
 
@@ -129,7 +127,7 @@ assert withGpm -> stdenv.hostPlatform.isLinux;
 assert withImageMagick -> (withX || withNS);
 assert withNS -> stdenv.hostPlatform.isDarwin && !(withX || variant == "macport");
 assert withPgtk -> withGTK3 && !withX;
-assert withXwidgets -> !noGui && (withGTK3 || withPgtk);
+assert withXwidgets -> (stdenv.isDarwin && withNS) || (!noGui && (withGTK3 || withPgtk));
 
 let
   libGccJitLibraryPaths = [
@@ -348,7 +346,7 @@ mkDerivation (finalAttrs: {
   ++ lib.optionals withXinput2 [
     libXi
   ]
-  ++ lib.optionals withXwidgets [
+  ++ lib.optionals (withXwidgets && stdenv.isLinux) [
     webkitgtk_4_0
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
