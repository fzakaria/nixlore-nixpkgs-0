From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpressureaudio: move to pkgs/by-name
Date: Sun, 23 Nov 2025 21:54:57 +0000
Message-ID: <464395.patch.5d5a9ac88c1c@nixpkgs.nixlore.dev>
In-Reply-To: <464395@nixpkgs.nixlore.dev>
References: <464395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464395/commits/5d5a9ac88c1c52f8ad54dd8af8bd46ea61e41a07
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpressureaudio/package.nix | 95 ++++++++++++++++++++
 pkgs/misc/apulse/pressureaudio.nix           | 91 -------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 95 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/li/libpressureaudio/package.nix
 delete mode 100644 pkgs/misc/apulse/pressureaudio.nix

diff --git a/pkgs/by-name/li/libpressureaudio/package.nix b/pkgs/by-name/li/libpressureaudio/package.nix
new file mode 100644
index 000000000000..70f021091ab1
--- /dev/null
+++ b/pkgs/by-name/li/libpressureaudio/package.nix
@@ -0,0 +1,95 @@
+{
+  stdenv,
+  apulse,
+  libpulseaudio,
+  pkg-config,
+  intltool,
+}:
+
+stdenv.mkDerivation {
+  pname = "libpressureaudio";
+  version = apulse.version;
+
+  src = libpulseaudio.src;
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    echo "Copying libraries from apulse."
+    mkdir -p $out/lib
+    ls ${apulse}/lib/apulse $out/lib
+    cp -a ${apulse}/lib/apulse/* $out/lib/
+
+    echo "Copying headers from pulseaudio."
+    mkdir -p $out/include/pulse
+    cp -a src/pulse/*.h $out/include/pulse
+
+    echo "Generating custom pkgconfig definitions."
+    mkdir -p $out/lib/pkgconfig
+    for a in libpulse.pc libpulse-simple.pc libpulse-mainloop-glib.pc ; do
+        cat > $out/lib/pkgconfig/$a << EOF
+    prefix=$out
+    libdir=$out/lib
+    includedir=$out/include
+
+    EOF
+    done
+
+    cat >> $out/lib/pkgconfig/libpulse.pc << EOF
+    Name: libpulse
+    Description: PulseAudio Client Interface
+    Version: ${libpulseaudio.version}-rebootstrapped
+    Libs: -L$out/lib -lpulse
+    Cflags: -I$out/include -D_REENTRANT
+    EOF
+
+    cat >> $out/lib/pkgconfig/libpulse-simple.pc << EOF
+    Name: libpulse-simple
+    Description: PulseAudio Simplified Synchronous Client Interface
+    Version: ${libpulseaudio.version}-rebootstrapped
+    Libs: -L$out/lib -lpulse-simple
+    Cflags: -I$out/include -D_REENTRANT
+    Requires: libpulse
+    EOF
+
+    cat >> $out/lib/pkgconfig/libpulse-mainloop-glib.pc << EOF
+    Name: libpulse-mainloop-glib
+    Description: PulseAudio GLib 2.0 Main Loop Wrapper
+    Version: ${libpulseaudio.version}-rebootstrapped
+    Libs: -L$out/lib -lpulse-mainloop-glib
+    Cflags: -I$out/include -D_REENTRANT
+    Requires: libpulse glib-2.0
+    EOF
+
+    runHook postInstall
+  '';
+
+  meta = apulse.meta // {
+    description = "Libpulse without any sound daemons over pure ALSA";
+    longDescription = ''
+      apulse (${apulse.meta.homepage}) implements most of libpulse
+      API over pure ALSA in 5% LOC of the original PulseAudio.
+
+      But apulse is made to be used as a wrapper that substitutes its
+      replacement libs into LD_LIBRARY_PATH. The problem with that is
+      that you still have to link against the original libpulse.
+
+      pressureaudio (http://git.r-36.net/pressureaudio/) wraps apulse
+      with everything you need to replace libpulse completely.
+
+      This derivation is a reimplementation of pressureaudio in pure
+      nix.
+
+      You can simply override libpulse with this and most
+      packages would just work.
+    '';
+  };
+}
diff --git a/pkgs/misc/apulse/pressureaudio.nix b/pkgs/misc/apulse/pressureaudio.nix
deleted file mode 100644
index 04bd56ca4253..000000000000
--- a/pkgs/misc/apulse/pressureaudio.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  stdenv,
-  apulse,
-  libpulseaudio,
-  pkg-config,
-  intltool,
-}:
-
-stdenv.mkDerivation {
-  pname = "libpressureaudio";
-  version = apulse.version;
-
-  src = libpulseaudio.src;
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    echo "Copying libraries from apulse."
-    mkdir -p $out/lib
-    ls ${apulse}/lib/apulse $out/lib
-    cp -a ${apulse}/lib/apulse/* $out/lib/
-
-    echo "Copying headers from pulseaudio."
-    mkdir -p $out/include/pulse
-    cp -a src/pulse/*.h $out/include/pulse
-
-    echo "Generating custom pkgconfig definitions."
-    mkdir -p $out/lib/pkgconfig
-    for a in libpulse.pc libpulse-simple.pc libpulse-mainloop-glib.pc ; do
-        cat > $out/lib/pkgconfig/$a << EOF
-    prefix=$out
-    libdir=$out/lib
-    includedir=$out/include
-
-    EOF
-    done
-
-    cat >> $out/lib/pkgconfig/libpulse.pc << EOF
-    Name: libpulse
-    Description: PulseAudio Client Interface
-    Version: ${libpulseaudio.version}-rebootstrapped
-    Libs: -L$out/lib -lpulse
-    Cflags: -I$out/include -D_REENTRANT
-    EOF
-
-    cat >> $out/lib/pkgconfig/libpulse-simple.pc << EOF
-    Name: libpulse-simple
-    Description: PulseAudio Simplified Synchronous Client Interface
-    Version: ${libpulseaudio.version}-rebootstrapped
-    Libs: -L$out/lib -lpulse-simple
-    Cflags: -I$out/include -D_REENTRANT
-    Requires: libpulse
-    EOF
-
-    cat >> $out/lib/pkgconfig/libpulse-mainloop-glib.pc << EOF
-    Name: libpulse-mainloop-glib
-    Description: PulseAudio GLib 2.0 Main Loop Wrapper
-    Version: ${libpulseaudio.version}-rebootstrapped
-    Libs: -L$out/lib -lpulse-mainloop-glib
-    Cflags: -I$out/include -D_REENTRANT
-    Requires: libpulse glib-2.0
-    EOF
-  '';
-
-  meta = apulse.meta // {
-    description = "Libpulse without any sound daemons over pure ALSA";
-    longDescription = ''
-      apulse (${apulse.meta.homepage}) implements most of libpulse
-      API over pure ALSA in 5% LOC of the original PulseAudio.
-
-      But apulse is made to be used as a wrapper that substitutes its
-      replacement libs into LD_LIBRARY_PATH. The problem with that is
-      that you still have to link against the original libpulse.
-
-      pressureaudio (http://git.r-36.net/pressureaudio/) wraps apulse
-      with everything you need to replace libpulse completely.
-
-      This derivation is a reimplementation of pressureaudio in pure
-      nix.
-
-      You can simply override libpulse with this and most
-      packages would just work.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0da1385b6946..8e7699144cb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9412,8 +9412,6 @@ with pkgs;
     libOnly = true;
   };
 
-  libpressureaudio = callPackage ../misc/apulse/pressureaudio.nix { };
-
   tomcat-native = callPackage ../servers/http/tomcat/tomcat-native.nix { };
 
   libmysqlclient = libmysqlclient_3_3;
