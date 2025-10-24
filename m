From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] linthesia: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:07 +0000
Message-ID: <455402.patch.8435c2e68443@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/8435c2e684435148db19937640f66e36174f5f94
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linthesia/package.nix | 63 +++++++++++++++++++++++++++
 pkgs/games/linthesia/default.nix      | 63 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/li/linthesia/package.nix
 delete mode 100644 pkgs/games/linthesia/default.nix

diff --git a/pkgs/by-name/li/linthesia/package.nix b/pkgs/by-name/li/linthesia/package.nix
new file mode 100644
index 000000000000..013366e8ff40
--- /dev/null
+++ b/pkgs/by-name/li/linthesia/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  SDL2,
+  SDL2_image,
+  SDL2_ttf,
+  alsa-lib,
+  fetchFromGitHub,
+  glibmm,
+  gtk3,
+  libGL,
+  libGLU,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  sqlite,
+  stdenv,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linthesia";
+  version = "unstable-2023-05-23";
+
+  src = fetchFromGitHub {
+    owner = "linthesia";
+    repo = "linthesia";
+    rev = "1f2701241f8865c2f5c14a97b81ae64884cf0396";
+    hash = "sha256-3uPcpDUGtAGW9q/u8Cn+0bNqikII1Y/a0PKARW/5nao=";
+  };
+
+  postPatch = ''
+    patchShebangs meson_post_install.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    libGL
+    libGLU
+    alsa-lib
+    glibmm
+    sqlite
+    SDL2
+    SDL2_ttf
+    SDL2_image
+    gtk3.out # icon cache
+  ];
+
+  meta = {
+    description = "Game of playing music using a MIDI keyboard following a MIDI file";
+    mainProgram = "linthesia";
+    inherit (finalAttrs.src.meta) homepage;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/games/linthesia/default.nix b/pkgs/games/linthesia/default.nix
deleted file mode 100644
index a214c80b7792..000000000000
--- a/pkgs/games/linthesia/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  alsa-lib,
-  fetchFromGitHub,
-  glibmm,
-  gtk3,
-  libGL,
-  libGLU,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  sqlite,
-  stdenv,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "linthesia";
-  version = "unstable-2023-05-23";
-
-  src = fetchFromGitHub {
-    owner = "linthesia";
-    repo = "linthesia";
-    rev = "1f2701241f8865c2f5c14a97b81ae64884cf0396";
-    sha256 = "sha256-3uPcpDUGtAGW9q/u8Cn+0bNqikII1Y/a0PKARW/5nao=";
-  };
-
-  postPatch = ''
-    patchShebangs meson_post_install.py
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    libGL
-    libGLU
-    alsa-lib
-    glibmm
-    sqlite
-    SDL2
-    SDL2_ttf
-    SDL2_image
-    gtk3.out # icon cache
-  ];
-
-  meta = with lib; {
-    description = "Game of playing music using a MIDI keyboard following a MIDI file";
-    mainProgram = "linthesia";
-    inherit (src.meta) homepage;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e163d061a653..f085454caa53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10012,8 +10012,6 @@ with pkgs;
   libkrun-sev = libkrun.override { variant = "sev"; };
   libkrun-tdx = libkrun.override { variant = "tdx"; };
 
-  linthesia = callPackage ../games/linthesia/default.nix { };
-
   projecteur = libsForQt5.callPackage ../os-specific/linux/projecteur { };
 
   lklWithFirewall = lkl.override { firewallSupport = true; };
