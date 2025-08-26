From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sladeUnstable: move to by/name
Date: Tue, 26 Aug 2025 17:11:50 +0000
Message-ID: <437187.patch.2786ce62888f@nixpkgs.nixlore.dev>
In-Reply-To: <437187@nixpkgs.nixlore.dev>
References: <437187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437187/commits/2786ce62888fb955ae8a15d29812e2c876f1320e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 78 ++++++++++++++++++++++
 pkgs/games/doom-ports/slade/git.nix        | 78 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  6 --
 4 files changed, 79 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/sl/slade-unstable/package.nix
 delete mode 100644 pkgs/games/doom-ports/slade/git.nix

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
new file mode 100644
index 000000000000..e8585e325b49
--- /dev/null
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  which,
+  zip,
+  wxGTK32,
+  gtk3,
+  sfml_2,
+  fluidsynth,
+  curl,
+  ftgl,
+  glew,
+  lua,
+  mpg123,
+  wrapGAppsHook3,
+  unstableGitUpdater,
+  libwebp,
+}:
+
+stdenv.mkDerivation {
+  pname = "slade";
+  version = "3.2.7-unstable-2025-08-19";
+
+  src = fetchFromGitHub {
+    owner = "sirjuddington";
+    repo = "SLADE";
+    rev = "62467e4ea9f41ac04e28bfed266731da22ff874c";
+    hash = "sha256-c32y2/u4HBH9AcUyacTUFrvzyWr0lz7dnsXmRRjlt2E=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    which
+    zip
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    wxGTK32
+    gtk3
+    sfml_2
+    fluidsynth
+    curl
+    ftgl
+    glew
+    lua
+    mpg123
+    libwebp
+  ];
+
+  cmakeFlags = [
+    "-DwxWidgets_LIBRARIES=${wxGTK32}/lib"
+    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxGTK32) "wx-config"))
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GDK_BACKEND : x11
+    )
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/sirjuddington/SLADE.git";
+  };
+
+  meta = {
+    description = "Doom editor";
+    homepage = "http://slade.mancubus.net/";
+    license = lib.licenses.gpl2Only; # https://github.com/sirjuddington/SLADE/issues/1754
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
deleted file mode 100644
index 75938f8c8c8f..000000000000
--- a/pkgs/games/doom-ports/slade/git.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  which,
-  zip,
-  wxGTK,
-  gtk3,
-  sfml_2,
-  fluidsynth,
-  curl,
-  ftgl,
-  glew,
-  lua,
-  mpg123,
-  wrapGAppsHook3,
-  unstableGitUpdater,
-  libwebp,
-}:
-
-stdenv.mkDerivation {
-  pname = "slade";
-  version = "3.2.7-unstable-2025-08-19";
-
-  src = fetchFromGitHub {
-    owner = "sirjuddington";
-    repo = "SLADE";
-    rev = "62467e4ea9f41ac04e28bfed266731da22ff874c";
-    hash = "sha256-c32y2/u4HBH9AcUyacTUFrvzyWr0lz7dnsXmRRjlt2E=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    which
-    zip
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    wxGTK
-    gtk3
-    sfml_2
-    fluidsynth
-    curl
-    ftgl
-    glew
-    lua
-    mpg123
-    libwebp
-  ];
-
-  cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
-    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxGTK) "wx-config"))
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix GDK_BACKEND : x11
-    )
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/sirjuddington/SLADE.git";
-  };
-
-  meta = {
-    description = "Doom editor";
-    homepage = "http://slade.mancubus.net/";
-    license = lib.licenses.gpl2Only; # https://github.com/sirjuddington/SLADE/issues/1754
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..54dbf3106912 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2123,6 +2123,7 @@ mapAliases {
   SkypeExport = skypeexport; # Added 2024-06-12
   skypeforlinux = throw "Skype has been shut down in May 2025"; # Added 2025-05-05
   slack-dark = throw "'slack-dark' has been renamed to/replaced by 'slack'"; # Converted to throw 2024-10-17
+  sladeUnstable = slade-unstable; # Added 2025-08-26
   slic3r = throw "'slic3r' has been removed because it is unmaintained"; # Added 2025-08-26
   slimerjs = throw "slimerjs does not work with any version of Firefox newer than 59; upstream ended the project in 2021. <https://slimerjs.org/faq.html#end-of-development>"; # added 2025-01-06
   sloccount = throw "'sloccount' has been removed because it is unmaintained. Consider migrating to 'loccount'"; # added 2025-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a15dde92a185..3976e32bc24d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13867,12 +13867,6 @@ with pkgs;
 
   enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
 
-  sladeUnstable = callPackage ../games/doom-ports/slade/git.nix {
-    wxGTK = wxGTK32.override {
-      withWebKit = true;
-    };
-  };
-
   zandronum = callPackage ../games/doom-ports/zandronum { };
 
   zandronum-server = zandronum.override {
