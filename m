From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: 4.17 -> 5.0-rc1
Date: Sun, 13 Sep 2026 17:58:22 +0000
Message-ID: <562966.patch.7e0fd9c04ff2@nixpkgs.nixlore.dev>
In-Reply-To: <562966@nixpkgs.nixlore.dev>
References: <562966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562966/commits/7e0fd9c04ff27954d5fd365c2e52c03db3b28707
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 47 ++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index b9edd713a410..48c7ec56369b 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -4,29 +4,47 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  hwdata,
+  kmod,
   libcap,
+  libconfuse,
   libite,
   libuev,
+  libxcrypt,
   shadow,
   sysctl,
+  util-linuxMinimal,
+  udevSupport ? false,
   plymouth,
   plymouthSupport ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "finit";
-  version = "4.17";
+  version = "5.0-rc1";
 
   src = fetchFromGitHub {
     owner = "finit-project";
     repo = "finit";
     tag = finalAttrs.version;
-    hash = "sha256-sH4xZNMEuIS+r6rVQAKnsHtSyTe2B6gdYcmH9J8eSZ0=";
+    hash = "sha256-RN1ec0SNsajmcKGFWkot550wXDCub71MDto0KsLovcY=";
   };
 
   postPatch = ''
     substituteInPlace plugins/modprobe.c --replace-fail \
       '"/lib/modules"' '"/run/booted-system/kernel-modules/lib/modules"'
+
+    substituteInPlace plugins/modules-load.c --replace-fail \
+      '"/sbin/modprobe"' '"${kmod}/bin/modprobe"'
+  ''
+  + lib.optionalString udevSupport ''
+    substituteInPlace keventd/uevent.c \
+      --replace-fail '"/sbin/modprobe", "modprobe"' '"${kmod}/bin/modprobe", "modprobe"' \
+      --replace-fail '"/usr/lib/firmware/' '"/run/current-system/firmware/lib/firmware/'
+
+    substituteInPlace keventd/builtin.c \
+      --replace-fail  '"/lib/udev/hwdb.d"' '"/run/current-system/sw/lib/udev/hwdb.d"' \
+      --replace-fail  '"/usr/share/hwdata/usb.ids"' '"${hwdata}/share/hwdata/usb.ids"'
   '';
 
   strictDeps = true;
@@ -38,9 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libcap
+    libconfuse
     libite
     libuev
-  ];
+    libxcrypt
+  ]
+  ++ lib.optionals udevSupport [ util-linuxMinimal ];
 
   outputs = [
     "out"
@@ -52,18 +73,18 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
 
-    # tweak default plugin list
-    "--enable-modules-load-plugin=yes"
-    "--enable-hotplug-plugin=no"
+    (lib.withFeature true "libsystemd")
+    (lib.enableFeature plymouthSupport "plymouth-plugin")
+    (lib.withFeature udevSupport "keventd")
 
-    # minimal replacement for systemd notification library
-    "--with-libsystemd"
+    # tweak default plugin list
+    (lib.enableFeature false "dbus-plugin")
+    (lib.enableFeature false "hotplug-plugin")
+    (lib.enableFeature true "modules-load-plugin")
+  ];
 
-    # monitor kernel events, like ac power status
-    "--with-keventd"
-  ]
-  ++ lib.optionals plymouthSupport [
-    "--enable-plymouth-plugin=yes"
+  installFlags = [
+    "dbuspolicydir=${placeholder "out"}/etc/dbus-1/system.d"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString (
