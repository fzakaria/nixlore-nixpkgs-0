From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] jack2: move to by-name
Date: Thu, 21 Aug 2025 08:34:23 +0000
Message-ID: <435514.patch.d7e587b9285d@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/d7e587b9285d8285d50b9c2de2094fc5ca2838b2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack2/package.nix | 127 ++++++++++++++++++++++++++++++
 pkgs/misc/jackaudio/default.nix   | 127 ------------------------------
 pkgs/top-level/all-packages.nix   |   2 -
 3 files changed, 127 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/by-name/ja/jack2/package.nix
 delete mode 100644 pkgs/misc/jackaudio/default.nix

diff --git a/pkgs/by-name/ja/jack2/package.nix b/pkgs/by-name/ja/jack2/package.nix
new file mode 100644
index 000000000000..5ff5b4b47661
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  pkg-config,
+  python3Packages,
+  makeWrapper,
+  libsamplerate,
+  wafHook,
+  # Darwin Dependencies
+  aften,
+
+  # BSD Dependencies
+  freebsd,
+
+  # Optional Dependencies
+  dbus ? null,
+  libffado ? null,
+  alsa-lib ? null,
+
+  # Extra options
+  prefix ? "",
+
+  testers,
+}:
+
+let
+  inherit (python3Packages) python dbus-python;
+  shouldUsePkg =
+    pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
+
+  libOnly = prefix == "lib";
+
+  optDbus = if stdenv.hostPlatform.isDarwin then null else shouldUsePkg dbus;
+  optPythonDBus = if libOnly then null else shouldUsePkg dbus-python;
+  optLibffado = if libOnly then null else shouldUsePkg libffado;
+  optAlsaLib = if libOnly then null else shouldUsePkg alsa-lib;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${prefix}jack2";
+  version = "1.9.22";
+
+  src = fetchFromGitHub {
+    owner = "jackaudio";
+    repo = "jack2";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-Cslfys5fcZDy0oee9/nM5Bd1+Cg4s/ayXjJJOSQCL4E=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    python
+    wafHook
+  ]
+  ++ lib.optionals (optDbus != null) [ makeWrapper ];
+  buildInputs = [
+    libsamplerate
+    optDbus
+    optPythonDBus
+    optLibffado
+    optAlsaLib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    aften
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    freebsd.libsysinfo
+  ];
+
+  patches = [
+    (fetchpatch2 {
+      # Python 3.12 support
+      name = "jack2-waf2.0.26.patch";
+      url = "https://github.com/jackaudio/jack2/commit/250420381b1a6974798939ad7104ab1a4b9a9994.patch";
+      hash = "sha256-M/H72lLTeddefqth4BSkEfySZRYMIzLErb7nIgVN0u8=";
+    })
+  ];
+
+  postPatch = ''
+    patchShebangs --build svnversion_regenerate.sh
+  '';
+
+  wafConfigureFlags = [
+    "--classic"
+    "--autostart=${if (optDbus != null) then "dbus" else "classic"}"
+  ]
+  ++ lib.optional (optDbus != null) "--dbus"
+  ++ lib.optional (optLibffado != null) "--firewire"
+  ++ lib.optional (optAlsaLib != null) "--alsa"
+  ++ lib.optional (
+    stdenv.hostPlatform != stdenv.buildPlatform
+  ) "--platform=${stdenv.hostPlatform.parsed.kernel.name}";
+
+  postInstall = (
+    if libOnly then
+      ''
+        rm -rf $out/{bin,share}
+        rm -rf $out/lib/{jack,libjacknet*,libjackserver*}
+      ''
+    else
+      lib.optionalString (optDbus != null) ''
+        wrapProgram $out/bin/jack_control --set PYTHONPATH $PYTHONPATH
+      ''
+  );
+
+  postFixup = ''
+    substituteInPlace "$dev/lib/pkgconfig/jack.pc" \
+      --replace-fail "$out/include" "$dev/include"
+  '';
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "JACK audio connection kit, version 2 with jackdbus";
+    homepage = "https://jackaudio.org";
+    license = lib.licenses.gpl2Plus;
+    pkgConfigModules = [ "jack" ];
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
deleted file mode 100644
index 5ff5b4b47661..000000000000
--- a/pkgs/misc/jackaudio/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  pkg-config,
-  python3Packages,
-  makeWrapper,
-  libsamplerate,
-  wafHook,
-  # Darwin Dependencies
-  aften,
-
-  # BSD Dependencies
-  freebsd,
-
-  # Optional Dependencies
-  dbus ? null,
-  libffado ? null,
-  alsa-lib ? null,
-
-  # Extra options
-  prefix ? "",
-
-  testers,
-}:
-
-let
-  inherit (python3Packages) python dbus-python;
-  shouldUsePkg =
-    pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
-
-  libOnly = prefix == "lib";
-
-  optDbus = if stdenv.hostPlatform.isDarwin then null else shouldUsePkg dbus;
-  optPythonDBus = if libOnly then null else shouldUsePkg dbus-python;
-  optLibffado = if libOnly then null else shouldUsePkg libffado;
-  optAlsaLib = if libOnly then null else shouldUsePkg alsa-lib;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "${prefix}jack2";
-  version = "1.9.22";
-
-  src = fetchFromGitHub {
-    owner = "jackaudio";
-    repo = "jack2";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Cslfys5fcZDy0oee9/nM5Bd1+Cg4s/ayXjJJOSQCL4E=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    python
-    wafHook
-  ]
-  ++ lib.optionals (optDbus != null) [ makeWrapper ];
-  buildInputs = [
-    libsamplerate
-    optDbus
-    optPythonDBus
-    optLibffado
-    optAlsaLib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    aften
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-    freebsd.libsysinfo
-  ];
-
-  patches = [
-    (fetchpatch2 {
-      # Python 3.12 support
-      name = "jack2-waf2.0.26.patch";
-      url = "https://github.com/jackaudio/jack2/commit/250420381b1a6974798939ad7104ab1a4b9a9994.patch";
-      hash = "sha256-M/H72lLTeddefqth4BSkEfySZRYMIzLErb7nIgVN0u8=";
-    })
-  ];
-
-  postPatch = ''
-    patchShebangs --build svnversion_regenerate.sh
-  '';
-
-  wafConfigureFlags = [
-    "--classic"
-    "--autostart=${if (optDbus != null) then "dbus" else "classic"}"
-  ]
-  ++ lib.optional (optDbus != null) "--dbus"
-  ++ lib.optional (optLibffado != null) "--firewire"
-  ++ lib.optional (optAlsaLib != null) "--alsa"
-  ++ lib.optional (
-    stdenv.hostPlatform != stdenv.buildPlatform
-  ) "--platform=${stdenv.hostPlatform.parsed.kernel.name}";
-
-  postInstall = (
-    if libOnly then
-      ''
-        rm -rf $out/{bin,share}
-        rm -rf $out/lib/{jack,libjacknet*,libjackserver*}
-      ''
-    else
-      lib.optionalString (optDbus != null) ''
-        wrapProgram $out/bin/jack_control --set PYTHONPATH $PYTHONPATH
-      ''
-  );
-
-  postFixup = ''
-    substituteInPlace "$dev/lib/pkgconfig/jack.pc" \
-      --replace-fail "$out/include" "$dev/include"
-  '';
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "JACK audio connection kit, version 2 with jackdbus";
-    homepage = "https://jackaudio.org";
-    license = lib.licenses.gpl2Plus;
-    pkgConfigModules = [ "jack" ];
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25162d3d5113..a9e295488e1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15394,8 +15394,6 @@ with pkgs;
   # using the new configuration style proposal which is unstable
   jack1 = callPackage ../misc/jackaudio/jack1.nix { };
 
-  jack2 = callPackage ../misc/jackaudio { };
-
   libjack2 = jack2.override { prefix = "lib"; };
 
   jack-autoconnect = libsForQt5.callPackage ../applications/audio/jack-autoconnect { };
