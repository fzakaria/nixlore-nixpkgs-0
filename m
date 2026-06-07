From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] blucontrol: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:22 +0000
Message-ID: <529310.patch.df17e07ade61@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/df17e07ade611342f8df0efb61983c5ab0e6a278
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blucontrol/wrapper.nix | 39 -------------------
 pkgs/by-name/bl/blucontrol/package.nix        | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 39 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/blucontrol/wrapper.nix
 create mode 100644 pkgs/by-name/bl/blucontrol/package.nix

diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
deleted file mode 100644
index eb004835ae20..000000000000
--- a/pkgs/applications/misc/blucontrol/wrapper.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  lib,
-  makeWrapper,
-  ghcWithPackages,
-  packages ? (_: [ ]),
-}:
-let
-  blucontrolEnv = ghcWithPackages (self: [ self.blucontrol ] ++ packages self);
-in
-stdenv.mkDerivation {
-  pname = "blucontrol-with-packages";
-  version = blucontrolEnv.version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = ''
-    makeWrapper ${blucontrolEnv}/bin/blucontrol $out/bin/blucontrol \
-      --prefix PATH : ${lib.makeBinPath [ blucontrolEnv ]}
-  '';
-
-  # trivial derivation
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  meta = {
-    description = "Configurable blue light filter";
-    mainProgram = "blucontrol";
-    longDescription = ''
-      This application is a blue light filter, with the main focus on configurability.
-      Configuration is done in Haskell in the style of xmonad.
-      Blucontrol makes use of monad transformers and allows monadic calculation of gamma values and recoloring. The user chooses, what will be captured in the monadic state.
-    '';
-    license = lib.licenses.bsd3;
-    homepage = "https://github.com/jumper149/blucontrol";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ jumper149 ];
-  };
-}
diff --git a/pkgs/by-name/bl/blucontrol/package.nix b/pkgs/by-name/bl/blucontrol/package.nix
new file mode 100644
index 000000000000..dfa595a6a1cb
--- /dev/null
+++ b/pkgs/by-name/bl/blucontrol/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  haskellPackages,
+  packages ? (_: [ ]),
+}:
+let
+  blucontrolEnv = haskellPackages.ghcWithPackages (self: [ self.blucontrol ] ++ packages self);
+in
+stdenv.mkDerivation {
+  pname = "blucontrol-with-packages";
+  version = blucontrolEnv.version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    makeWrapper ${blucontrolEnv}/bin/blucontrol $out/bin/blucontrol \
+      --prefix PATH : ${lib.makeBinPath [ blucontrolEnv ]}
+  '';
+
+  # trivial derivation
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  meta = {
+    description = "Configurable blue light filter";
+    mainProgram = "blucontrol";
+    longDescription = ''
+      This application is a blue light filter, with the main focus on configurability.
+      Configuration is done in Haskell in the style of xmonad.
+      Blucontrol makes use of monad transformers and allows monadic calculation of gamma values and recoloring. The user chooses, what will be captured in the monadic state.
+    '';
+    license = lib.licenses.bsd3;
+    homepage = "https://github.com/jumper149/blucontrol";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ jumper149 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc4510c6f1be..82fc3ac9432e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8760,10 +8760,6 @@ with pkgs;
 
   bitwig-studio = bitwig-studio6;
 
-  blucontrol = callPackage ../applications/misc/blucontrol/wrapper.nix {
-    inherit (haskellPackages) ghcWithPackages;
-  };
-
   breezy = with python3Packages; toPythonApplication breezy;
 
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
