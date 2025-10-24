From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] rogue: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:25 +0000
Message-ID: <455402.patch.c37ed775a74e@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/c37ed775a74ef97b80ff14b1ec7fc184779d33a2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogue/package.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/games/rogue/default.nix      | 31 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 ----
 3 files changed, 31 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ro/rogue/package.nix
 delete mode 100644 pkgs/games/rogue/default.nix

diff --git a/pkgs/by-name/ro/rogue/package.nix b/pkgs/by-name/ro/rogue/package.nix
new file mode 100644
index 000000000000..67209409c59b
--- /dev/null
+++ b/pkgs/by-name/ro/rogue/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rogue";
+  version = "5.4.4";
+
+  src = fetchurl {
+    urls = [
+      "https://src.fedoraproject.org/repo/pkgs/rogue/rogue${finalAttrs.version}-src.tar.gz/033288f46444b06814c81ea69d96e075/rogue${finalAttrs.version}-src.tar.gz"
+      "http://ftp.vim.org/ftp/pub/ftp/os/Linux/distr/slitaz/sources/packages-cooking/r/rogue${finalAttrs.version}-src.tar.gz"
+      "http://rogue.rogueforge.net/files/rogue${lib.versions.majorMinor finalAttrs.version}/rogue${finalAttrs.version}-src.tar.gz"
+    ];
+    sha256 = "18g81274d0f7sr04p7h7irz0d53j6kd9j1y3zbka1gcqq0gscdvx";
+  };
+
+  buildInputs = [ ncurses5 ];
+
+  meta = {
+    homepage = "http://rogue.rogueforge.net/rogue-5-4/";
+    description = "Final version of the original Rogue game developed for the UNIX operating system";
+    mainProgram = "rogue";
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/games/rogue/default.nix b/pkgs/games/rogue/default.nix
deleted file mode 100644
index dcb16306767a..000000000000
--- a/pkgs/games/rogue/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rogue";
-  version = "5.4.4";
-
-  src = fetchurl {
-    urls = [
-      "https://src.fedoraproject.org/repo/pkgs/rogue/rogue${version}-src.tar.gz/033288f46444b06814c81ea69d96e075/rogue${version}-src.tar.gz"
-      "http://ftp.vim.org/ftp/pub/ftp/os/Linux/distr/slitaz/sources/packages-cooking/r/rogue${version}-src.tar.gz"
-      "http://rogue.rogueforge.net/files/rogue${lib.versions.majorMinor version}/rogue${version}-src.tar.gz"
-    ];
-    sha256 = "18g81274d0f7sr04p7h7irz0d53j6kd9j1y3zbka1gcqq0gscdvx";
-  };
-
-  buildInputs = [ ncurses ];
-
-  meta = with lib; {
-    homepage = "http://rogue.rogueforge.net/rogue-5-4/";
-    description = "Final version of the original Rogue game developed for the UNIX operating system";
-    mainProgram = "rogue";
-    platforms = platforms.all;
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30891541bbd1..c6395d07aee7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13310,10 +13310,6 @@ with pkgs;
 
   vkquake = callPackage ../by-name/qu/quakespasm/vulkan.nix { };
 
-  rogue = callPackage ../games/rogue {
-    ncurses = ncurses5;
-  };
-
   rott-shareware = callPackage ../by-name/ro/rott/package.nix {
     buildShareware = true;
   };
