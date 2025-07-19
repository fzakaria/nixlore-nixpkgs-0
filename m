From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgpod: unpin autotools
Date: Sat, 19 Jul 2025 03:40:30 +0000
Message-ID: <426565.patch.931442f9ec65@nixpkgs.nixlore.dev>
In-Reply-To: <426565@nixpkgs.nixlore.dev>
References: <426565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426565/commits/931442f9ec65b68cbebc944b9c6bde64a5bf26c0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpod/package.nix | 2 ++
 pkgs/top-level/all-packages.nix     | 4 ----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libgpod/package.nix b/pkgs/by-name/li/libgpod/package.nix
index 87f00bb23df2..89cd588a4b04 100644
--- a/pkgs/by-name/li/libgpod/package.nix
+++ b/pkgs/by-name/li/libgpod/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   perlPackages,
+  gtk-doc,
   intltool,
   autoreconfHook,
   pkg-config,
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       autoreconfHook
+      gtk-doc
       intltool
       pkg-config
       udevCheckHook
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 819fa06dc2fd..ddef2c1e35e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8619,10 +8619,6 @@ with pkgs;
     genPosixLockObjOnly = true;
   };
 
-  libgpod = callPackage ../by-name/li/libgpod/package.nix {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
-
   libindicator-gtk2 = libindicator.override { gtkVersion = "2"; };
   libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
   inherit (callPackage ../development/libraries/libliftoff { }) libliftoff_0_4 libliftoff_0_5;
