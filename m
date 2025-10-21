From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] puredata: move to by-name/
Date: Tue, 21 Oct 2025 00:10:43 +0000
Message-ID: <454032.patch.161046a6d033@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/161046a6d03393f7b00e6b215376cedb8bbf99e4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puredata/default.nix  | 78 -------------------
 .../audio/puredata/expose-error.patch         | 13 ----
 pkgs/applications/audio/puredata/wrapper.nix  | 22 ------
 pkgs/by-name/pu/puredata/expose-error.patch   | 13 ++++
 pkgs/by-name/pu/puredata/package.nix          | 78 +++++++++++++++++++
 pkgs/by-name/pu/puredata/wrapper.nix          | 22 ++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 7 files changed, 114 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/audio/puredata/default.nix
 delete mode 100644 pkgs/applications/audio/puredata/expose-error.patch
 delete mode 100644 pkgs/applications/audio/puredata/wrapper.nix
 create mode 100644 pkgs/by-name/pu/puredata/expose-error.patch
 create mode 100644 pkgs/by-name/pu/puredata/package.nix
 create mode 100644 pkgs/by-name/pu/puredata/wrapper.nix

diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
deleted file mode 100644
index ed397e2a936f..000000000000
--- a/pkgs/applications/audio/puredata/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  gettext,
-  makeWrapper,
-  alsa-lib,
-  libjack2,
-  tk,
-  fftw,
-  portaudio,
-  portmidi,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "puredata";
-  version = "0.55-2";
-
-  src = fetchurl {
-    url = "http://msp.ucsd.edu/Software/pd-${version}.src.tar.gz";
-    hash = "sha256-EIKX+NHdGQ346LtKSsNIeSrM9wT5ogUtk8uoybi7Wls=";
-  };
-
-  patches = [
-    # expose error function used by dependents
-    ./expose-error.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    makeWrapper
-  ];
-
-  buildInputs = [
-    fftw
-    libjack2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    portmidi
-    portaudio
-  ];
-
-  configureFlags = [
-    "--enable-fftw"
-    "--enable-jack"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "--enable-alsa"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--enable-portaudio"
-    "--enable-portmidi"
-    "--without-local-portaudio"
-    "--without-local-portmidi"
-    "--disable-jack-framework"
-    "--with-wish=${tk}/bin/wish8.6"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/pd --prefix PATH : ${lib.makeBinPath [ tk ]}
-    wrapProgram $out/bin/pd-gui --prefix PATH : ${lib.makeBinPath [ tk ]}
-  '';
-
-  meta = with lib; {
-    description = ''Real-time graphical programming environment for audio, video, and graphical processing'';
-    homepage = "http://puredata.info";
-    license = licenses.bsd3;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ carlthome ];
-    mainProgram = "pd";
-    changelog = "https://msp.puredata.info/Pd_documentation/x5.htm#s1";
-  };
-}
diff --git a/pkgs/applications/audio/puredata/expose-error.patch b/pkgs/applications/audio/puredata/expose-error.patch
deleted file mode 100644
index 3d7d4103d40b..000000000000
--- a/pkgs/applications/audio/puredata/expose-error.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/m_pd.h b/src/m_pd.h
-index c658fa5..a3a506c 100644
---- a/src/m_pd.h
-+++ b/src/m_pd.h
-@@ -8,6 +8,8 @@
- extern "C" {
- #endif
- 
-+extern void error(const char* fmt, ...);
-+
- #define PD_MAJOR_VERSION 0
- #define PD_MINOR_VERSION 54
- #define PD_BUGFIX_VERSION 1
diff --git a/pkgs/applications/audio/puredata/wrapper.nix b/pkgs/applications/audio/puredata/wrapper.nix
deleted file mode 100644
index 526dd0f3da38..000000000000
--- a/pkgs/applications/audio/puredata/wrapper.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  symlinkJoin,
-  puredata,
-  makeWrapper,
-  plugins,
-}:
-
-let
-  puredataFlags = map (x: "-path ${x}/") plugins;
-in
-symlinkJoin {
-  name = "puredata-with-plugins-${puredata.version}";
-
-  paths = [ puredata ] ++ plugins;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/pd \
-      --add-flags "${toString puredataFlags}"
-  '';
-}
diff --git a/pkgs/by-name/pu/puredata/expose-error.patch b/pkgs/by-name/pu/puredata/expose-error.patch
new file mode 100644
index 000000000000..3d7d4103d40b
--- /dev/null
+++ b/pkgs/by-name/pu/puredata/expose-error.patch
@@ -0,0 +1,13 @@
+diff --git a/src/m_pd.h b/src/m_pd.h
+index c658fa5..a3a506c 100644
+--- a/src/m_pd.h
++++ b/src/m_pd.h
+@@ -8,6 +8,8 @@
+ extern "C" {
+ #endif
+ 
++extern void error(const char* fmt, ...);
++
+ #define PD_MAJOR_VERSION 0
+ #define PD_MINOR_VERSION 54
+ #define PD_BUGFIX_VERSION 1
diff --git a/pkgs/by-name/pu/puredata/package.nix b/pkgs/by-name/pu/puredata/package.nix
new file mode 100644
index 000000000000..ed397e2a936f
--- /dev/null
+++ b/pkgs/by-name/pu/puredata/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  gettext,
+  makeWrapper,
+  alsa-lib,
+  libjack2,
+  tk,
+  fftw,
+  portaudio,
+  portmidi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "puredata";
+  version = "0.55-2";
+
+  src = fetchurl {
+    url = "http://msp.ucsd.edu/Software/pd-${version}.src.tar.gz";
+    hash = "sha256-EIKX+NHdGQ346LtKSsNIeSrM9wT5ogUtk8uoybi7Wls=";
+  };
+
+  patches = [
+    # expose error function used by dependents
+    ./expose-error.patch
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    makeWrapper
+  ];
+
+  buildInputs = [
+    fftw
+    libjack2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    portmidi
+    portaudio
+  ];
+
+  configureFlags = [
+    "--enable-fftw"
+    "--enable-jack"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--enable-alsa"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--enable-portaudio"
+    "--enable-portmidi"
+    "--without-local-portaudio"
+    "--without-local-portmidi"
+    "--disable-jack-framework"
+    "--with-wish=${tk}/bin/wish8.6"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/pd --prefix PATH : ${lib.makeBinPath [ tk ]}
+    wrapProgram $out/bin/pd-gui --prefix PATH : ${lib.makeBinPath [ tk ]}
+  '';
+
+  meta = with lib; {
+    description = ''Real-time graphical programming environment for audio, video, and graphical processing'';
+    homepage = "http://puredata.info";
+    license = licenses.bsd3;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ carlthome ];
+    mainProgram = "pd";
+    changelog = "https://msp.puredata.info/Pd_documentation/x5.htm#s1";
+  };
+}
diff --git a/pkgs/by-name/pu/puredata/wrapper.nix b/pkgs/by-name/pu/puredata/wrapper.nix
new file mode 100644
index 000000000000..526dd0f3da38
--- /dev/null
+++ b/pkgs/by-name/pu/puredata/wrapper.nix
@@ -0,0 +1,22 @@
+{
+  symlinkJoin,
+  puredata,
+  makeWrapper,
+  plugins,
+}:
+
+let
+  puredataFlags = map (x: "-path ${x}/") plugins;
+in
+symlinkJoin {
+  name = "puredata-with-plugins-${puredata.version}";
+
+  paths = [ puredata ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/pd \
+      --add-flags "${toString puredataFlags}"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f219668bf496..2431e91887a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12138,9 +12138,8 @@ with pkgs;
 
   pulseview = libsForQt5.callPackage ../applications/science/electronics/pulseview { };
 
-  puredata = callPackage ../applications/audio/puredata { };
   puredata-with-plugins =
-    plugins: callPackage ../applications/audio/puredata/wrapper.nix { inherit plugins; };
+    plugins: callPackage ../by-name/pu/puredata/wrapper.nix { inherit plugins; };
 
   pure-maps = libsForQt5.callPackage ../applications/misc/pure-maps { };
 
