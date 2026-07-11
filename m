From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] celestia: move to by-name/
Date: Sat, 11 Jul 2026 00:30:02 +0000
Message-ID: <540555.patch.a44c25bf74ee@nixpkgs.nixlore.dev>
In-Reply-To: <540555@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555/commits/a44c25bf74eeacc68db1e2ecebd77838ba697b88
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/celestia/default.nix    | 78 -------------------
 pkgs/by-name/ce/celestia/package.nix          | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 78 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/science/astronomy/celestia/default.nix
 create mode 100644 pkgs/by-name/ce/celestia/package.nix

diff --git a/pkgs/applications/science/astronomy/celestia/default.nix b/pkgs/applications/science/astronomy/celestia/default.nix
deleted file mode 100644
index d7215163a78b..000000000000
--- a/pkgs/applications/science/astronomy/celestia/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  pkg-config,
-  libglut,
-  gtk2,
-  gtkglext,
-  libjpeg_turbo,
-  libtheora,
-  libxmu,
-  lua,
-  libGLU,
-  libGL,
-  perl,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "celestia";
-  version = "1.6.4";
-
-  src = fetchFromGitHub {
-    owner = "CelestiaProject";
-    repo = "Celestia";
-    rev = version;
-    sha256 = "sha256-MkElGo1ZR0ImW/526QlDE1ePd+VOQxwkX7l+0WyZ6Vs=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/CelestiaProject/Celestia/commit/94894bed3bf98d41c5097e7829d491d8ff8d4a62.patch?full_index=1";
-      hash = "sha256-hEZ6BhSEx6Qm+fLisc63xSCDT6GX92AHD0BuldOhzFk=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail "dnl AM_GNU_GETTEXT_VERSION([0.15])" "AM_GNU_GETTEXT_VERSION([0.15])"
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-  buildInputs = [
-    libglut
-    gtk2
-    gtkglext
-    lua
-    perl
-    libjpeg_turbo
-    libtheora
-    libxmu
-    libGLU
-    libGL
-  ];
-
-  configureFlags = [
-    "--with-gtk"
-    "--with-lua=${lua}"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://celestiaproject.space/";
-    description = "Real-time 3D simulation of space";
-    mainProgram = "celestia";
-    changelog = "https://github.com/CelestiaProject/Celestia/releases/tag/${version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      returntoreality
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ce/celestia/package.nix b/pkgs/by-name/ce/celestia/package.nix
new file mode 100644
index 000000000000..8e6d4fbcace6
--- /dev/null
+++ b/pkgs/by-name/ce/celestia/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  pkg-config,
+  libglut,
+  gtk2,
+  gnome2,
+  libjpeg_turbo,
+  libtheora,
+  libxmu,
+  lua,
+  libGLU,
+  libGL,
+  perl,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "celestia";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+    owner = "CelestiaProject";
+    repo = "Celestia";
+    rev = version;
+    sha256 = "sha256-MkElGo1ZR0ImW/526QlDE1ePd+VOQxwkX7l+0WyZ6Vs=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/CelestiaProject/Celestia/commit/94894bed3bf98d41c5097e7829d491d8ff8d4a62.patch?full_index=1";
+      hash = "sha256-hEZ6BhSEx6Qm+fLisc63xSCDT6GX92AHD0BuldOhzFk=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "dnl AM_GNU_GETTEXT_VERSION([0.15])" "AM_GNU_GETTEXT_VERSION([0.15])"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+  buildInputs = [
+    libglut
+    gtk2
+    gnome2.gtkglext
+    lua
+    perl
+    libjpeg_turbo
+    libtheora
+    libxmu
+    libGLU
+    libGL
+  ];
+
+  configureFlags = [
+    "--with-gtk"
+    "--with-lua=${lua}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://celestiaproject.space/";
+    description = "Real-time 3D simulation of space";
+    mainProgram = "celestia";
+    changelog = "https://github.com/CelestiaProject/Celestia/releases/tag/${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      returntoreality
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06ef7f62abba..5e653ed6bde4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10581,10 +10581,6 @@ with pkgs;
 
   boinc-headless = boinc.override { headless = true; };
 
-  celestia = callPackage ../applications/science/astronomy/celestia {
-    inherit (gnome2) gtkglext;
-  };
-
   faissWithCuda = faiss.override {
     cudaSupport = true;
   };
