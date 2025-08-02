From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snes9x: move out of top-level
Date: Sat, 02 Aug 2025 13:18:18 +0000
Message-ID: <430374.patch.615e5d7b86f5@nixpkgs.nixlore.dev>
In-Reply-To: <430374@nixpkgs.nixlore.dev>
References: <430374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430374/commits/615e5d7b86f5526e66e24acac1e9efae9b054524
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snes9x-gtk/package.nix | 7 +++++++
 pkgs/by-name/sn/snes9x/package.nix     | 4 ++--
 pkgs/top-level/all-packages.nix        | 4 ----
 3 files changed, 9 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/sn/snes9x-gtk/package.nix

diff --git a/pkgs/by-name/sn/snes9x-gtk/package.nix b/pkgs/by-name/sn/snes9x-gtk/package.nix
new file mode 100644
index 000000000000..8f730606b891
--- /dev/null
+++ b/pkgs/by-name/sn/snes9x-gtk/package.nix
@@ -0,0 +1,7 @@
+{
+  snes9x,
+}:
+
+snes9x.override {
+  withGtk = true;
+}
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index ce94e1acf870..c5945095beb4 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
     hash = "sha256-INMVyB3alwmsApO7ToAaUWgh7jlg2MeLxqHCEnUO88U=";
   };
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
         Version build with ${interface} interface.
       '';
       license = lib.licenses.unfreeRedistributable // {
-        url = "https://github.com/snes9xgit/snes9x/blob/${finalAttrs.src.rev}/LICENSE";
+        url = "https://github.com/snes9xgit/snes9x/blob/${finalAttrs.src.tag}/LICENSE";
       };
       mainProgram = "snes9x";
       maintainers = with lib.maintainers; [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..98208dcd3f26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1439,10 +1439,6 @@ with pkgs;
     stdenv = gcc14Stdenv;
   };
 
-  snes9x-gtk = snes9x.override {
-    withGtk = true;
-  };
-
   winetricks = callPackage ../applications/emulators/wine/winetricks.nix { };
 
   zsnes = pkgsi686Linux.callPackage ../applications/emulators/zsnes { };
