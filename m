From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] gruvbox-dark-icons-gtk: move to by-name/
Date: Sat, 06 Dec 2025 02:25:35 +0000
Message-ID: <468303.patch.d11d3431df6c@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/d11d3431df6c4e2e42207d40320becd73109f8dd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/gruvbox-dark-icons-gtk/package.nix     | 46 +++++++++++++++++++
 .../icons/gruvbox-dark-icons-gtk/default.nix  | 46 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 46 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/gr/gruvbox-dark-icons-gtk/package.nix
 delete mode 100644 pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix

diff --git a/pkgs/by-name/gr/gruvbox-dark-icons-gtk/package.nix b/pkgs/by-name/gr/gruvbox-dark-icons-gtk/package.nix
new file mode 100644
index 000000000000..1095643dbd14
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-dark-icons-gtk/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  gnome-icon-theme,
+  hicolor-icon-theme,
+  libsForQt5,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gruvbox-dark-icons-gtk";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jmattheis";
+    repo = "gruvbox-dark-icons-gtk";
+    rev = "v${finalAttrs.version}";
+    sha256 = "1fks2rrrb62ybzn8gqan5swcgksrb579vk37bx4xpwkc552dz2z2";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [
+    libsForQt5.breeze-icons
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
+
+  installPhase = ''
+    mkdir -p $out/share/icons/oomox-gruvbox-dark
+    rm README.md
+    cp -r * $out/share/icons/oomox-gruvbox-dark
+    gtk-update-icon-cache $out/share/icons/oomox-gruvbox-dark
+  '';
+
+  dontDropIconThemeCache = true;
+
+  meta = {
+    description = "Gruvbox icons for GTK based desktop environments";
+    homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nomisiv ];
+  };
+})
diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
deleted file mode 100644
index f0cd2ed87c5f..000000000000
--- a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  breeze-icons,
-  gnome-icon-theme,
-  hicolor-icon-theme,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "gruvbox-dark-icons-gtk";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "jmattheis";
-    repo = "gruvbox-dark-icons-gtk";
-    rev = "v${version}";
-    sha256 = "1fks2rrrb62ybzn8gqan5swcgksrb579vk37bx4xpwkc552dz2z2";
-  };
-
-  nativeBuildInputs = [ gtk3 ];
-
-  propagatedBuildInputs = [
-    breeze-icons
-    gnome-icon-theme
-    hicolor-icon-theme
-  ];
-
-  installPhase = ''
-    mkdir -p $out/share/icons/oomox-gruvbox-dark
-    rm README.md
-    cp -r * $out/share/icons/oomox-gruvbox-dark
-    gtk-update-icon-cache $out/share/icons/oomox-gruvbox-dark
-  '';
-
-  dontDropIconThemeCache = true;
-
-  meta = with lib; {
-    description = "Gruvbox icons for GTK based desktop environments";
-    homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.nomisiv ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e253086941a..3fceac5dfd79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10368,10 +10368,6 @@ with pkgs;
     gruppled-white-lite-cursors
     ;
 
-  gruvbox-dark-icons-gtk = callPackage ../data/icons/gruvbox-dark-icons-gtk {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix { });
 
   /**
