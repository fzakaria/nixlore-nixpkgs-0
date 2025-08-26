From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] slade: move to by-name
Date: Tue, 26 Aug 2025 17:11:47 +0000
Message-ID: <437187.patch.44c9f687aea7@nixpkgs.nixlore.dev>
In-Reply-To: <437187@nixpkgs.nixlore.dev>
References: <437187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437187/commits/44c9f687aea7eff0e89ecc6c618d80bb7f650c1a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade/package.nix       | 74 +++++++++++++++++++++++++
 pkgs/games/doom-ports/slade/default.nix | 74 -------------------------
 pkgs/top-level/all-packages.nix         |  6 --
 3 files changed, 74 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/sl/slade/package.nix
 delete mode 100644 pkgs/games/doom-ports/slade/default.nix

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
new file mode 100644
index 000000000000..994e37dab762
--- /dev/null
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -0,0 +1,74 @@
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
+  freeimage,
+  ftgl,
+  glew,
+  lua,
+  mpg123,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slade";
+  version = "3.2.7";
+
+  src = fetchFromGitHub {
+    owner = "sirjuddington";
+    repo = "SLADE";
+    rev = version;
+    hash = "sha256-+i506uzO2q/9k7en6CKs4ui9gjszrMOYwW+V9W5Lvns=";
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
+    freeimage
+    ftgl
+    glew
+    lua
+    mpg123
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
+  meta = {
+    description = "Doom editor";
+    homepage = "http://slade.mancubus.net/";
+    license = lib.licenses.gpl2Only; # https://github.com/sirjuddington/SLADE/issues/1754
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix
deleted file mode 100644
index e804417ee625..000000000000
--- a/pkgs/games/doom-ports/slade/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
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
-  freeimage,
-  ftgl,
-  glew,
-  lua,
-  mpg123,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "slade";
-  version = "3.2.7";
-
-  src = fetchFromGitHub {
-    owner = "sirjuddington";
-    repo = "SLADE";
-    rev = version;
-    hash = "sha256-+i506uzO2q/9k7en6CKs4ui9gjszrMOYwW+V9W5Lvns=";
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
-    freeimage
-    ftgl
-    glew
-    lua
-    mpg123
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
-  meta = {
-    description = "Doom editor";
-    homepage = "http://slade.mancubus.net/";
-    license = lib.licenses.gpl2Only; # https://github.com/sirjuddington/SLADE/issues/1754
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd93bce55693..a15dde92a185 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13867,12 +13867,6 @@ with pkgs;
 
   enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
 
-  slade = callPackage ../games/doom-ports/slade {
-    wxGTK = wxGTK32.override {
-      withWebKit = true;
-    };
-  };
-
   sladeUnstable = callPackage ../games/doom-ports/slade/git.nix {
     wxGTK = wxGTK32.override {
       withWebKit = true;
