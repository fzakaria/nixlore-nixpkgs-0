From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] qubes-gui-common: init at 4.2.5
Date: Wed, 11 Sep 2024 15:55:45 +0000
Message-ID: <341215.patch.147321574565@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/147321574565b966b8e005226813f4fde4ffc31d
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-gui-common/package.nix  |  25 ++++
 .../0001-fix-make-shmoverride-initfirst.patch |  25 ++++
 pkgs/by-name/qu/qubes-gui-daemon/package.nix  | 111 ++++++++++++++++++
 3 files changed, 161 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-gui-common/package.nix
 create mode 100644 pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
 create mode 100644 pkgs/by-name/qu/qubes-gui-daemon/package.nix

diff --git a/pkgs/by-name/qu/qubes-gui-common/package.nix b/pkgs/by-name/qu/qubes-gui-common/package.nix
new file mode 100644
index 000000000000..017bfd1584f9
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-gui-common/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+let
+  version = "4.2.5";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-gui-common";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rv80X/wecXRtJ3HhHgksJd43AKvLQTHyX8e1EJPwEO0=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  inherit version src;
+  name = "qubes-gui-common";
+
+  buildPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r include $out/
+  '';
+}
diff --git a/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch b/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
new file mode 100644
index 000000000000..0091ef3a24c2
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
@@ -0,0 +1,25 @@
+From bdc4bea56e3e034e9b117bc1fdd5aeb601caf5f1 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Wed, 25 Sep 2024 23:34:35 +0200
+Subject: [PATCH] fix: make shmoverride initfirst
+
+---
+ shmoverride/Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/shmoverride/Makefile b/shmoverride/Makefile
+index 854742f..e3f9b70 100644
+--- a/shmoverride/Makefile
++++ b/shmoverride/Makefile
+@@ -37,7 +37,7 @@ all: shmoverride.so X-wrapper-qubes
+ 
+ shmoverride.so: shmoverride.o ./list.o
+ 	$(CC) $(CFLAGS) $(extra_cflags) -shared -o shmoverride.so \
+-		shmoverride.o list.o -ldl -lxenctrl -lxengnttab -Wl,-Bsymbolic
++		shmoverride.o list.o -ldl -lxenctrl -lxengnttab -Wl,-Bsymbolic -Wl,-z,initfirst
+ 
+ vpath %.c ../common
+ 
+-- 
+2.46.0
+
diff --git a/pkgs/by-name/qu/qubes-gui-daemon/package.nix b/pkgs/by-name/qu/qubes-gui-daemon/package.nix
new file mode 100644
index 000000000000..4f943389687f
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-gui-daemon/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  xorg,
+  libconfig,
+  libnotify,
+  glib,
+  qubes-core-vchan-xen,
+  qubes-gui-common,
+  qubes-linux-utils,
+  qubes-vmm-xen,
+  help2man,
+  pulseaudio,
+  qubes-core-qubesdb,
+  python3,
+  runCommand,
+  xwayland,
+  makeWrapper,
+}:
+let
+  inherit (python3.pkgs) wrapPython xcffib qubes-imgconverter;
+
+  version = "4.3.3";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-gui-daemon";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-m/a/JrDd3na7pKuYW+p+J/FoDx0bLeKHtO/QB+c88q0=";
+  };
+  daemon = stdenv.mkDerivation {
+    inherit version src;
+    name = "qubes-gui-daemon";
+
+    patches = [
+      # Daemon crashes on NixOS without this patch. Submitted to upstream
+      # https://github.com/QubesOS/qubes-gui-daemon/pull/148
+      ./0001-fix-make-shmoverride-initfirst.patch
+    ];
+
+    nativeBuildInputs = [
+      pkg-config
+      help2man
+      wrapPython
+    ];
+
+    buildInputs = [
+      xorg.libX11.dev
+      xorg.libxcb.dev
+      xorg.xcbutil.dev
+      xorg.libXrandr.dev
+      libnotify.dev
+      glib
+      libconfig
+      qubes-core-vchan-xen
+      qubes-gui-common
+      qubes-linux-utils
+      qubes-core-qubesdb
+      qubes-vmm-xen.dev
+      pulseaudio
+    ];
+
+    buildFlags = ["all"];
+
+    postInstall = ''
+      mv $out/usr/* $out/
+      mv $out/lib64/* $out/lib
+      rm -d $out/{usr,lib64}
+
+      substituteInPlace $out/etc/xdg/autostart/qubes-{icon-receiver,screen-layout-watches}.desktop \
+        --replace-fail "Exec=/usr/" "$out/"
+      substituteInPlace $out/lib/qubes/icon-receiver \
+        --replace-fail "#!/usr/bin/python3" "#!/usr/bin/env python3"
+      wrapPythonProgramsIn $out/lib/qubes "${qubes-imgconverter}" "${xcffib}"
+    '';
+
+    # Package setups fortification by itself, nixos flags cause "_FORTIFY_SOURCE redefined" error
+    hardeningDisable = ["fortify"];
+
+    makeFlags = [ "DESTDIR=$(out)" ];
+  };
+  # TODO: Patch xwayland derivation instead, and pass wrapper flags here?
+  xwayland-patched = runCommand "xwayland-qubes" {
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+  } ''
+    mkdir -p $out
+    cp -r ${xwayland}/* $out/
+    chmod -R a+w $out/bin
+
+    wrapProgram $out/bin/Xwayland \
+      --prefix LD_PRELOAD : ${daemon}/lib/qubes-gui-daemon/shmoverride.so
+    substituteInPlace $out/share/applications/org.freedesktop.Xwayland.desktop \
+      --replace-fail "Exec=${xwayland}/bin/Xwayland" "Exec=$out/bin/Xwayland"
+  '';
+in
+daemon.overrideAttrs {
+  passthru = {
+    xwayland = xwayland-patched;
+  };
+
+  meta = {
+    description = "Qubes GUID and Xorg LD_PRELOAD payload";
+    homepage = "https://qubes-os.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ lach sigmasquadron ];
+    platforms = lib.platforms.linux;
+  };
+}
