From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] adapta-gtk-theme: make use of `parallel`
Date: Sun, 02 Aug 2026 22:00:23 +0000
Message-ID: <548594.patch.e7dae7621f69@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/e7dae7621f6991bb9f414a74ccebdf1d240171ee
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU Parallel was added to nativeBuildInputs almost 10 years ago in
31702666574390d442a4dc36568208c261678976, but as far as I can tell it
always remained opt-in by upstream and thus unused.

The speed up is decent, so let's make use of it instead of removing it.
---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index 844e2174a5e0..e301979beac2 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./disable-gtk2.patch
   ];
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -47,12 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
   ];
 
-  postPatch = "patchShebangs .";
+  postPatch = ''
+    substituteInPlace gtk/Makefile.am \
+      --replace-fail "--jobs 100%" '--jobs ''${NIX_BUILD_CORES}'
+
+    patchShebangs .
+  '';
 
   configureFlags = [
     "--disable-gtk_legacy"
     "--disable-gtk_next"
     "--disable-unity"
+    "--enable-parallel"
   ];
 
   meta = {
