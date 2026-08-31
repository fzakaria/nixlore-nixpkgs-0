From: "Tony Brown" <me@tb148.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idle_detect: init at 0.9.2.0
Date: Mon, 31 Aug 2026 05:54:44 +0000
Message-ID: <558249.patch.44669a8f2cd6@nixpkgs.nixlore.dev>
In-Reply-To: <558249@nixpkgs.nixlore.dev>
References: <558249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558249/commits/44669a8f2cd6c544086036b5aaa940edcbde3377
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idle_detect/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/id/idle_detect/package.nix

diff --git a/pkgs/by-name/id/idle_detect/package.nix b/pkgs/by-name/id/idle_detect/package.nix
new file mode 100644
index 000000000000..9e345631654f
--- /dev/null
+++ b/pkgs/by-name/id/idle_detect/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  coreutils,
+  cmake,
+  pkg-config,
+  ninja,
+  wayland-scanner,
+  dbus,
+  glib,
+  libevdev,
+  libx11,
+  libxscrnsaver,
+  wayland,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "idle_detect";
+  version = "0.9.2.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jamescowens";
+    repo = "idle_detect";
+    tag = finalAttrs.version;
+    hash = "sha256-gY9bLHsLE/1XGxe4WrF3CwMF2VIAenvfJvJmaqYvJxs=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \''${CMAKE_INSTALL_PREFIX}/\''${CMAKE_INSTALL_BINDIR} \''${CMAKE_INSTALL_BINDIR} \
+      --replace-fail /\''${CMAKE_INSTALL_SYSCONFDIR} \''${CMAKE_INSTALL_SYSCONFDIR} \
+      --replace-fail /etc/xdg/autostart \''${CMAKE_INSTALL_SYSCONFDIR}/xdg/autostart
+    substituteInPlace dc_event_detection.service.in \
+      --replace-fail /bin/sleep ${coreutils}/bin/sleep \
+      --replace-fail /etc/event_detect.conf $out/etc/event_detect.conf
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ninja
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    libevdev
+    libx11
+    libxscrnsaver
+    wayland
+  ];
+
+  meta = {
+    description = "Compact C++ service for idle detection on a Linux workstation";
+    homepage = "https://github.com/jamescowens/idle_detect";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tb148 ];
+    platforms = lib.platforms.linux;
+  };
+})
