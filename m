From: "Bram Duvigneau" <bram@bramd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brltty: make bluetooth, python and tcl support optional
Date: Tue, 21 Jul 2026 22:43:33 +0000
Message-ID: <544358.patch.62413a8c2a91@nixpkgs.nixlore.dev>
In-Reply-To: <544358@nixpkgs.nixlore.dev>
References: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358/commits/62413a8c2a919e9e8294fce7ebfe797ff031449e
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BRLTTY's closure is 374 MiB, almost none of which is BRLTTY itself ($out is
about 5 MiB). It is dominated by references:

  python3 (208 MiB)  installed bindings, plus the latex-access contraction
                     table, which is an executable table implemented in Python
  bluez   (163 MiB)  libbluetooth, which pulls in libical, icu4c and dbus
  tcl                installed bindings

None of these are needed to drive a braille display, so this adds the same
kind of toggles the package already has for ALSA and systemd. With
bluetoothSupport, pythonSupport and tclSupport disabled, bin/brltty and the
drivers reference nothing but glibc.

Bluetooth is worth calling out separately: BRLTTY's own dracut module disables
it in the initramfs by default because it is insecure there, as the link keys
of all paired devices end up in the image.

Assisted-by: Claude Code (Claude Opus 4.8, claude-opus-4-8)
---
 pkgs/by-name/br/brltty/package.nix | 36 +++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index a66caaf297d9..788e156b0fba 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -3,8 +3,11 @@
   stdenv,
   fetchurl,
   pkg-config,
+  pythonSupport ? true,
   python3,
+  bluetoothSupport ? stdenv.hostPlatform.isLinux,
   bluez,
+  tclSupport ? true,
   tcl,
   acl,
   polkitSupport ? lib.meta.availableOn stdenv.hostPlatform polkit,
@@ -33,19 +36,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
+    tcl # One of the build scripts requires tclsh, regardless of tclSupport
+    udevCheckHook
+  ]
+  ++ lib.optionals pythonSupport [
     python3.pkgs.cython
     python3.pkgs.setuptools
-    tcl # One of build scripts require tclsh
-    udevCheckHook
   ];
   buildInputs = [
-    bluez
     ncurses.dev
-    tcl # For TCL bindings
   ]
   ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional bluetoothSupport bluez
   ++ lib.optional polkitSupport polkit
-  ++ lib.optional systemdSupport systemdMinimal;
+  ++ lib.optional systemdSupport systemdMinimal
+  ++ lib.optional tclSupport tcl; # For TCL bindings
 
   doInstallCheck = true;
 
@@ -64,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   makeFlags = [
-    "PYTHON_PREFIX=$(out)"
     "SYSTEMD_UNITS_DIRECTORY=$(out)/lib/systemd/system"
     "SYSTEMD_USERS_DIRECTORY=$(out)/lib/sysusers.d"
     "SYSTEMD_FILES_DIRECTORY=$(out)/lib/tmpfiles.d"
@@ -73,14 +77,30 @@ stdenv.mkDerivation (finalAttrs: {
     "UDEV_RULES_TYPE=all"
     "POLKIT_POLICY_DIR=$(out)/share/polkit-1/actions"
     "POLKIT_RULE_DIR=$(out)/share/polkit-1/rules.d"
-    "TCL_DIR=$(out)/lib"
-  ];
+  ]
+  ++ lib.optional pythonSupport "PYTHON_PREFIX=$(out)"
+  ++ lib.optional tclSupport "TCL_DIR=$(out)/lib";
   configureFlags = [
     "--with-writable-directory=/run/brltty"
     "--with-updatable-directory=/var/lib/brltty"
     "--with-api-socket-path=/var/lib/BrlAPI"
     (lib.enableFeature polkitSupport "polkit")
+    (lib.enableFeature pythonSupport "python-bindings")
+    (lib.enableFeature tclSupport "tcl-bindings")
+    (lib.withFeature bluetoothSupport "bluetooth-package")
   ];
+
+  # latex-access is an executable contraction table implemented in Python, so
+  # it cannot work without Python — and shipping it would keep a reference to
+  # python3 (~200 MiB) in the closure of an otherwise Python-free build.
+  postFixup = lib.optionalString (!pythonSupport) ''
+    rm -f $out/etc/brltty/Contraction/latex-access.ctb
+  '';
+
+  # Enforce the "Python-free closure" guarantee above: if a future upstream
+  # table (or a rename of latex-access.ctb) reintroduces a python3 reference,
+  # fail the build rather than silently pulling ~200 MiB back in.
+  disallowedReferences = lib.optionals (!pythonSupport) [ python3 ];
   installFlags = [
     "install-systemd"
     "install-udev"
