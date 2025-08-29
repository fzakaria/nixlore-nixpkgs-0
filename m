From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 29 Aug 2025 08:31:05 +0000
Message-ID: <433833.c3236199824@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#issuecomment-3236199824
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix, though it is not nice.
Problem seems to be the package arguments calling the `stdenv.hostPlatform.emulatorAvailable` function, which checks qemu things which then inf-recs due to qemu pulling python of course. This can be fixed by splitting the sources into its own entirely independent drv, see the following patch:


```diff
diff --git a/pkgs/by-name/bl/bluez-headers/package.nix b/pkgs/by-name/bl/bluez-headers/package.nix
index bfb1c18b4ab8..02110debe7d9 100644
--- a/pkgs/by-name/bl/bluez-headers/package.nix
+++ b/pkgs/by-name/bl/bluez-headers/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  bluez,
+  bluez-sources,
   ...
 }:
 
@@ -10,15 +10,18 @@
 
 stdenv.mkDerivation {
   pname = "bluez-headers";
-  inherit (bluez) version src;
+  inherit (bluez-sources) version meta;
+  src = bluez-sources;
 
   dontConfigure = true;
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/include/bluetooth
     cp -v lib/*.h "$out/include/bluetooth/"
-  '';
 
-  inherit (bluez) meta;
+    runHook postInstall
+  '';
 }
diff --git a/pkgs/by-name/bl/bluez-sources/package.nix b/pkgs/by-name/bl/bluez-sources/package.nix
new file mode 100644
index 000000000000..4df2d603b494
--- /dev/null
+++ b/pkgs/by-name/bl/bluez-sources/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gitUpdater,
+
+  # passtru tests
+  bluez,
+  bluez-headers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluez-sources";
+  version = "5.83"; # For 5.84: update lib to lib/bluetooth in passthru.bluetooth-headers
+
+  src = fetchurl {
+    url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
+    hash = "sha256-EIUi2QnSIFgTmb/sk9qrYgNVOc7vPdo+eZcHhcY70kw=";
+  };
+
+  patches = [
+    (fetchurl {
+      name = "static.patch";
+      url = "https://lore.kernel.org/linux-bluetooth/20250703182908.2370130-1-hi@alyssa.is/raw";
+      hash = "sha256-4Yz3ljsn2emJf+uTcJO4hG/YXvjERtitce71TZx5Hak=";
+    })
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r * $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = gitUpdater {
+      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git";
+    };
+    tests = {
+      inherit bluez bluez-headers;
+    };
+  };
+
+  meta = {
+    homepage = "https://www.bluez.org/";
+    description = "Official Linux Bluetooth protocol stack";
+    changelog = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=${finalAttrs.version}";
+    license = with lib.licenses; [
+      bsd2
+      gpl2Plus
+      lgpl21Plus
+      mit
+    ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index b5664643072c..a2ba1a257ed9 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -7,7 +7,6 @@
   docutils,
   ell,
   enableExperimental ? false,
-  fetchurl,
   glib,
   json_c,
   libical,
@@ -22,26 +21,15 @@
   installTests ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  gitUpdater,
   udevCheckHook,
+  bluez-sources,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  version = "5.83"; # For 5.84: update lib to lib/bluetooth in passthru.bluetooth-headers
+  inherit (bluez-sources) version; # For 5.84: update lib to lib/bluetooth in passthru.bluetooth-headers
 
-  src = fetchurl {
-    url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-EIUi2QnSIFgTmb/sk9qrYgNVOc7vPdo+eZcHhcY70kw=";
-  };
-
-  patches = [
-    (fetchurl {
-      name = "static.patch";
-      url = "https://lore.kernel.org/linux-bluetooth/20250703182908.2370130-1-hi@alyssa.is/raw";
-      hash = "sha256-4Yz3ljsn2emJf+uTcJO4hG/YXvjERtitce71TZx5Hak=";
-    })
-  ];
+  src = bluez-sources;
 
   buildInputs = [
     alsa-lib
@@ -182,22 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = gitUpdater {
-    url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git";
-  };
-
-  meta = {
-    homepage = "https://www.bluez.org/";
-    description = "Official Linux Bluetooth protocol stack";
-    changelog = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=${finalAttrs.version}";
-    license = with lib.licenses; [
-      bsd2
-      gpl2Plus
-      lgpl21Plus
-      mit
-    ];
+  meta = bluez-sources.meta // {
     mainProgram = "btinfo";
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
   };
 })

```
