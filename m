From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] bibata-cursors-translucent: move to by-name/
Date: Sat, 06 Dec 2025 02:25:31 +0000
Message-ID: <468303.patch.555d3ea2197e@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/555d3ea2197e3a7d00d42909d742544cd8bb53c1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-broken-symlinks.patch            | 80 +++++++++++++++++++
 .../bi/bibata-cursors-translucent/package.nix | 34 ++++++++
 .../0001-fix-broken-symlinks.patch            | 80 -------------------
 .../data/icons/bibata-cursors/translucent.nix | 34 --------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 114 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/bi/bibata-cursors-translucent/0001-fix-broken-symlinks.patch
 create mode 100644 pkgs/by-name/bi/bibata-cursors-translucent/package.nix
 delete mode 100644 pkgs/data/icons/bibata-cursors/0001-fix-broken-symlinks.patch
 delete mode 100644 pkgs/data/icons/bibata-cursors/translucent.nix

diff --git a/pkgs/by-name/bi/bibata-cursors-translucent/0001-fix-broken-symlinks.patch b/pkgs/by-name/bi/bibata-cursors-translucent/0001-fix-broken-symlinks.patch
new file mode 100644
index 000000000000..ecf451e51987
--- /dev/null
+++ b/pkgs/by-name/bi/bibata-cursors-translucent/0001-fix-broken-symlinks.patch
@@ -0,0 +1,80 @@
+diff --git a/Bibata_Ghost/cursors/diamond_cross b/Bibata_Ghost/cursors/diamond_cross
+deleted file mode 120000
+index f406d83..0000000
+--- a/Bibata_Ghost/cursors/diamond_cross
++++ /dev/null
+@@ -1 +0,0 @@
+-diamond_cross
+\ No newline at end of file
+diff --git a/Bibata_Ghost/cursors/draft_large b/Bibata_Ghost/cursors/draft_large
+index 1ab4059..490f177 120000
+--- a/Bibata_Ghost/cursors/draft_large
++++ b/Bibata_Ghost/cursors/draft_large
+@@ -1 +1 @@
+-daft
+\ No newline at end of file
++draft
+\ No newline at end of file
+diff --git a/Bibata_Ghost/cursors/ew-resize b/Bibata_Ghost/cursors/ew-resize
+index c5694de..572e2ca 120000
+--- a/Bibata_Ghost/cursors/ew-resize
++++ b/Bibata_Ghost/cursors/ew-resize
+@@ -1 +1 @@
+-side_hor
+\ No newline at end of file
++size-hor
+\ No newline at end of file
+diff --git a/Bibata_Spirit/cursors/diamond_cross b/Bibata_Spirit/cursors/diamond_cross
+deleted file mode 120000
+index f406d83..0000000
+--- a/Bibata_Spirit/cursors/diamond_cross
++++ /dev/null
+@@ -1 +0,0 @@
+-diamond_cross
+\ No newline at end of file
+diff --git a/Bibata_Spirit/cursors/draft_large b/Bibata_Spirit/cursors/draft_large
+index 1ab4059..490f177 120000
+--- a/Bibata_Spirit/cursors/draft_large
++++ b/Bibata_Spirit/cursors/draft_large
+@@ -1 +1 @@
+-daft
+\ No newline at end of file
++draft
+\ No newline at end of file
+diff --git a/Bibata_Spirit/cursors/ew-resize b/Bibata_Spirit/cursors/ew-resize
+index c5694de..572e2ca 120000
+--- a/Bibata_Spirit/cursors/ew-resize
++++ b/Bibata_Spirit/cursors/ew-resize
+@@ -1 +1 @@
+-side_hor
+\ No newline at end of file
++size-hor
+\ No newline at end of file
+diff --git a/Bibata_Tinted/cursors/diamond_cross b/Bibata_Tinted/cursors/diamond_cross
+deleted file mode 120000
+index f406d83..0000000
+--- a/Bibata_Tinted/cursors/diamond_cross
++++ /dev/null
+@@ -1 +0,0 @@
+-diamond_cross
+\ No newline at end of file
+diff --git a/Bibata_Tinted/cursors/draft_large b/Bibata_Tinted/cursors/draft_large
+index 1ab4059..490f177 120000
+--- a/Bibata_Tinted/cursors/draft_large
++++ b/Bibata_Tinted/cursors/draft_large
+@@ -1 +1 @@
+-daft
+\ No newline at end of file
++draft
+\ No newline at end of file
+diff --git a/Bibata_Tinted/cursors/ew-resize b/Bibata_Tinted/cursors/ew-resize
+index c5694de..572e2ca 120000
+--- a/Bibata_Tinted/cursors/ew-resize
++++ b/Bibata_Tinted/cursors/ew-resize
+@@ -1 +1 @@
+-side_hor
+\ No newline at end of file
++size-hor
+\ No newline at end of file
+-- 
+2.50.1
diff --git a/pkgs/by-name/bi/bibata-cursors-translucent/package.nix b/pkgs/by-name/bi/bibata-cursors-translucent/package.nix
new file mode 100644
index 000000000000..89687d203247
--- /dev/null
+++ b/pkgs/by-name/bi/bibata-cursors-translucent/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "bibata-cursors-translucent";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Silicasandwhich";
+    repo = "Bibata_Cursor_Translucent";
+    rev = "v${version}";
+    sha256 = "sha256-RroynJfdFpu+Wl9iw9NrAc9wNZsSxWI+heJXUTwEe7s=";
+  };
+
+  patches = [
+    ./0001-fix-broken-symlinks.patch
+  ];
+
+  installPhase = ''
+    install -dm 0755 $out/share/icons
+    cp -pr Bibata_* $out/share/icons/
+  '';
+
+  meta = with lib; {
+    description = "Translucent Varient of the Material Based Cursor";
+    homepage = "https://github.com/Silicasandwhich/Bibata_Cursor_Translucent";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/data/icons/bibata-cursors/0001-fix-broken-symlinks.patch b/pkgs/data/icons/bibata-cursors/0001-fix-broken-symlinks.patch
deleted file mode 100644
index ecf451e51987..000000000000
--- a/pkgs/data/icons/bibata-cursors/0001-fix-broken-symlinks.patch
+++ /dev/null
@@ -1,80 +0,0 @@
-diff --git a/Bibata_Ghost/cursors/diamond_cross b/Bibata_Ghost/cursors/diamond_cross
-deleted file mode 120000
-index f406d83..0000000
---- a/Bibata_Ghost/cursors/diamond_cross
-+++ /dev/null
-@@ -1 +0,0 @@
--diamond_cross
-\ No newline at end of file
-diff --git a/Bibata_Ghost/cursors/draft_large b/Bibata_Ghost/cursors/draft_large
-index 1ab4059..490f177 120000
---- a/Bibata_Ghost/cursors/draft_large
-+++ b/Bibata_Ghost/cursors/draft_large
-@@ -1 +1 @@
--daft
-\ No newline at end of file
-+draft
-\ No newline at end of file
-diff --git a/Bibata_Ghost/cursors/ew-resize b/Bibata_Ghost/cursors/ew-resize
-index c5694de..572e2ca 120000
---- a/Bibata_Ghost/cursors/ew-resize
-+++ b/Bibata_Ghost/cursors/ew-resize
-@@ -1 +1 @@
--side_hor
-\ No newline at end of file
-+size-hor
-\ No newline at end of file
-diff --git a/Bibata_Spirit/cursors/diamond_cross b/Bibata_Spirit/cursors/diamond_cross
-deleted file mode 120000
-index f406d83..0000000
---- a/Bibata_Spirit/cursors/diamond_cross
-+++ /dev/null
-@@ -1 +0,0 @@
--diamond_cross
-\ No newline at end of file
-diff --git a/Bibata_Spirit/cursors/draft_large b/Bibata_Spirit/cursors/draft_large
-index 1ab4059..490f177 120000
---- a/Bibata_Spirit/cursors/draft_large
-+++ b/Bibata_Spirit/cursors/draft_large
-@@ -1 +1 @@
--daft
-\ No newline at end of file
-+draft
-\ No newline at end of file
-diff --git a/Bibata_Spirit/cursors/ew-resize b/Bibata_Spirit/cursors/ew-resize
-index c5694de..572e2ca 120000
---- a/Bibata_Spirit/cursors/ew-resize
-+++ b/Bibata_Spirit/cursors/ew-resize
-@@ -1 +1 @@
--side_hor
-\ No newline at end of file
-+size-hor
-\ No newline at end of file
-diff --git a/Bibata_Tinted/cursors/diamond_cross b/Bibata_Tinted/cursors/diamond_cross
-deleted file mode 120000
-index f406d83..0000000
---- a/Bibata_Tinted/cursors/diamond_cross
-+++ /dev/null
-@@ -1 +0,0 @@
--diamond_cross
-\ No newline at end of file
-diff --git a/Bibata_Tinted/cursors/draft_large b/Bibata_Tinted/cursors/draft_large
-index 1ab4059..490f177 120000
---- a/Bibata_Tinted/cursors/draft_large
-+++ b/Bibata_Tinted/cursors/draft_large
-@@ -1 +1 @@
--daft
-\ No newline at end of file
-+draft
-\ No newline at end of file
-diff --git a/Bibata_Tinted/cursors/ew-resize b/Bibata_Tinted/cursors/ew-resize
-index c5694de..572e2ca 120000
---- a/Bibata_Tinted/cursors/ew-resize
-+++ b/Bibata_Tinted/cursors/ew-resize
-@@ -1 +1 @@
--side_hor
-\ No newline at end of file
-+size-hor
-\ No newline at end of file
--- 
-2.50.1
diff --git a/pkgs/data/icons/bibata-cursors/translucent.nix b/pkgs/data/icons/bibata-cursors/translucent.nix
deleted file mode 100644
index 89687d203247..000000000000
--- a/pkgs/data/icons/bibata-cursors/translucent.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "bibata-cursors-translucent";
-  version = "1.1.2";
-
-  src = fetchFromGitHub {
-    owner = "Silicasandwhich";
-    repo = "Bibata_Cursor_Translucent";
-    rev = "v${version}";
-    sha256 = "sha256-RroynJfdFpu+Wl9iw9NrAc9wNZsSxWI+heJXUTwEe7s=";
-  };
-
-  patches = [
-    ./0001-fix-broken-symlinks.patch
-  ];
-
-  installPhase = ''
-    install -dm 0755 $out/share/icons
-    cp -pr Bibata_* $out/share/icons/
-  '';
-
-  meta = with lib; {
-    description = "Translucent Varient of the Material Based Cursor";
-    homepage = "https://github.com/Silicasandwhich/Bibata_Cursor_Translucent";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f75f8cc15b98..6adc455d2e9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10300,8 +10300,6 @@ with pkgs;
 
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
 
-  bibata-cursors-translucent = callPackage ../data/icons/bibata-cursors/translucent.nix { };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
