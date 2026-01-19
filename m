From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: withEmacsPlus, patches for darwin
Date: Mon, 19 Jan 2026 07:17:35 +0000
Message-ID: <481563.patch.100af27fc267@nixpkgs.nixlore.dev>
In-Reply-To: <481563@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563/commits/100af27fc267689b18781e8998f5364de3fc22ca
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Light-weight patchset for various versions of emacs to make it more darwin
native. See https://github.com/d12frosted/homebrew-emacs-plus
---
 .../applications/editors/emacs/make-emacs.nix | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f9e5c7367dcd..08e56926ca2f 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -19,6 +19,7 @@
   dbus,
   emacsPackagesFor,
   fetchpatch,
+  fetchFromGitHub,
   gettext,
   giflib,
   glib-networking,
@@ -73,6 +74,8 @@
   withCairo ? withX,
   withCsrc ? true,
   withDbus ? stdenv.hostPlatform.isLinux,
+  # https://github.com/d12frosted/homebrew-emacs-plus
+  withEmacsPlus ? false,
   # https://github.com/emacs-mirror/emacs/blob/emacs-30.2/etc/NEWS#L52-L56
   withGcMarkTrace ? false,
   withGTK3 ? withPgtk && !noGui,
@@ -125,6 +128,7 @@ assert (withGTK3 && !withNS && variant != "macport") -> withX || withPgtk;
 assert noGui -> !(withX || withGTK3 || withNS || variant == "macport");
 assert withAcl -> stdenv.hostPlatform.isLinux;
 assert withAlsaLib -> stdenv.hostPlatform.isLinux;
+assert withEmacsPlus -> (stdenv.hostPlatform.isDarwin && variant != "macport");
 assert withGpm -> stdenv.hostPlatform.isLinux;
 assert withImageMagick -> (withX || withNS);
 assert withNS -> stdenv.hostPlatform.isDarwin && !(withX || variant == "macport");
@@ -140,6 +144,12 @@ let
   ++ lib.optionals (stdenv.cc ? cc.lib.libgcc) [
     "${lib.getLib stdenv.cc.cc.lib.libgcc}/lib"
   ];
+  emacsPlus = fetchFromGitHub {
+    owner = "d12frosted";
+    repo = "homebrew-emacs-plus";
+    rev = "ffd7b5d2be09476a5c790ae2723de3a3e049401a";
+    hash = "sha256-82jRHHGCD0GLCBrvo1R3F5MEfA+G4ia9gMn4dy8h1Ec=";
+  };
 
   withWebkitgtk = withXwidgets && stdenv.hostPlatform.isLinux;
 in
@@ -162,6 +172,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit src;
 
+  prePatch =
+    let
+      emacsPlusPatches = "${emacsPlus}/patches/emacs-${lib.versions.major finalAttrs.version}";
+    in
+    lib.optionalString withEmacsPlus ''
+      for f in ${emacsPlusPatches}/*; do
+        appendToVar patches "$f"
+      done
+    '';
+
   patches =
     patches fetchpatch
     ++ lib.optionals withNativeCompilation [
@@ -198,7 +218,7 @@ stdenv.mkDerivation (finalAttrs: {
       )
     ];
 
-  postPatch = lib.concatStringsSep "\n" [
+  postPatch = lib.concatLines [
     (lib.optionalString srcRepo ''
       rm -fr .git
     '')
@@ -244,8 +264,6 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail '("/etc/mailcap" system)' \
                        '("/etc/mailcap" system) ("${mailcap}/etc/mailcap" system)'
     ''
-
-    ""
   ];
 
   nativeBuildInputs = [
