From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] boinc: move to by-name
Date: Thu, 21 Aug 2025 16:51:27 +0000
Message-ID: <435614.patch.9071245fdff9@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/9071245fdff905b64fe574ea36daad615615bd49
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/boinc/default.nix            | 95 -------------------
 pkgs/by-name/bo/boinc/package.nix             | 95 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 96 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/boinc/default.nix
 create mode 100644 pkgs/by-name/bo/boinc/package.nix

diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
deleted file mode 100644
index 9b88c6d4ab60..000000000000
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  autoconf,
-  automake,
-  pkg-config,
-  m4,
-  curl,
-  libGLU,
-  libGL,
-  libXmu,
-  libXi,
-  libglut,
-  libjpeg,
-  libtool,
-  wxGTK32,
-  xcbutil,
-  sqlite,
-  gtk3,
-  patchelf,
-  libXScrnSaver,
-  libnotify,
-  libX11,
-  libxcb,
-  headless ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "boinc";
-  version = "8.2.5";
-
-  src = fetchFromGitHub {
-    name = "${pname}-${version}-src";
-    owner = "BOINC";
-    repo = "boinc";
-    rev = "client_release/${lib.versions.majorMinor version}/${version}";
-    hash = "sha256-e5XkGAnMvqG/rRc9Vpw9QNPbpkTwcJ//DDuBqfrSRhE=";
-  };
-
-  nativeBuildInputs = [
-    libtool
-    automake
-    autoconf
-    m4
-    pkg-config
-  ];
-
-  buildInputs = [
-    curl
-    sqlite
-    patchelf
-  ]
-  ++ lib.optionals (!headless) [
-    libGLU
-    libGL
-    libXmu
-    libXi
-    libglut
-    libjpeg
-    wxGTK32
-    gtk3
-    libXScrnSaver
-    libnotify
-    libX11
-    libxcb
-    xcbutil
-  ];
-
-  NIX_LDFLAGS = lib.optionalString (!headless) "-lX11";
-
-  preConfigure = ''
-    ./_autosetup
-  '';
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--disable-server"
-    "--sysconfdir=${placeholder "out"}/etc"
-  ]
-  ++ lib.optionals headless [ "--disable-manager" ];
-
-  postInstall = ''
-    install --mode=444 -D 'client/scripts/boinc-client.service' "$out/etc/systemd/system/boinc.service"
-  '';
-
-  meta = with lib; {
-    description = "Free software for distributed and grid computing";
-    homepage = "https://boinc.berkeley.edu/";
-    license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
new file mode 100644
index 000000000000..9b88c6d4ab60
--- /dev/null
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -0,0 +1,95 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+  pkg-config,
+  m4,
+  curl,
+  libGLU,
+  libGL,
+  libXmu,
+  libXi,
+  libglut,
+  libjpeg,
+  libtool,
+  wxGTK32,
+  xcbutil,
+  sqlite,
+  gtk3,
+  patchelf,
+  libXScrnSaver,
+  libnotify,
+  libX11,
+  libxcb,
+  headless ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "boinc";
+  version = "8.2.5";
+
+  src = fetchFromGitHub {
+    name = "${pname}-${version}-src";
+    owner = "BOINC";
+    repo = "boinc";
+    rev = "client_release/${lib.versions.majorMinor version}/${version}";
+    hash = "sha256-e5XkGAnMvqG/rRc9Vpw9QNPbpkTwcJ//DDuBqfrSRhE=";
+  };
+
+  nativeBuildInputs = [
+    libtool
+    automake
+    autoconf
+    m4
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    sqlite
+    patchelf
+  ]
+  ++ lib.optionals (!headless) [
+    libGLU
+    libGL
+    libXmu
+    libXi
+    libglut
+    libjpeg
+    wxGTK32
+    gtk3
+    libXScrnSaver
+    libnotify
+    libX11
+    libxcb
+    xcbutil
+  ];
+
+  NIX_LDFLAGS = lib.optionalString (!headless) "-lX11";
+
+  preConfigure = ''
+    ./_autosetup
+  '';
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--disable-server"
+    "--sysconfdir=${placeholder "out"}/etc"
+  ]
+  ++ lib.optionals headless [ "--disable-manager" ];
+
+  postInstall = ''
+    install --mode=444 -D 'client/scripts/boinc-client.service' "$out/etc/systemd/system/boinc.service"
+  '';
+
+  meta = with lib; {
+    description = "Free software for distributed and grid computing";
+    homepage = "https://boinc.berkeley.edu/";
+    license = licenses.lgpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dacc4a7d7ffd..a9a825ed9ad1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15240,9 +15240,7 @@ with pkgs;
 
   ### SCIENCE / MISC
 
-  boinc = callPackage ../applications/science/misc/boinc { };
-
-  boinc-headless = callPackage ../applications/science/misc/boinc { headless = true; };
+  boinc-headless = boinc.override { headless = true; };
 
   celestia = callPackage ../applications/science/astronomy/celestia {
     inherit (gnome2) gtkglext;
