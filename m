From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] jack1: move to by-name
Date: Thu, 21 Aug 2025 08:34:24 +0000
Message-ID: <435514.patch.92b63189be44@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/92b63189be447b478784bac8fe4d8ec82e4ab415
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack1/package.nix | 62 +++++++++++++++++++++++++++++++
 pkgs/misc/jackaudio/jack1.nix     | 62 -------------------------------
 pkgs/top-level/all-packages.nix   |  3 --
 3 files changed, 62 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/ja/jack1/package.nix
 delete mode 100644 pkgs/misc/jackaudio/jack1.nix

diff --git a/pkgs/by-name/ja/jack1/package.nix b/pkgs/by-name/ja/jack1/package.nix
new file mode 100644
index 000000000000..fa31d8ae5fbb
--- /dev/null
+++ b/pkgs/by-name/ja/jack1/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+
+  # Optional Dependencies
+  alsa-lib ? null,
+  db ? null,
+  libuuid ? null,
+  libffado ? null,
+  celt_0_7 ? null,
+
+  testers,
+}:
+
+let
+  shouldUsePkg =
+    pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
+
+  optAlsaLib = shouldUsePkg alsa-lib;
+  optDb = shouldUsePkg db;
+  optLibuuid = shouldUsePkg libuuid;
+  optLibffado = shouldUsePkg libffado;
+  optCelt = shouldUsePkg celt_0_7;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jack1";
+  version = "0.126.0";
+
+  src = fetchurl {
+    url = "https://github.com/jackaudio/jack1/releases/download/${finalAttrs.version}/jack1-${finalAttrs.version}.tar.gz";
+    hash = "sha256-eykOnce5JirDKNQe74DBBTyXAT76y++jBHfLmypUReo=";
+  };
+
+  configureFlags = [
+    (lib.enableFeature (optLibffado != null) "firewire")
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    optAlsaLib
+    optDb
+    optLibffado
+    optCelt
+  ];
+  propagatedBuildInputs = [ optLibuuid ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "JACK audio connection kit";
+    homepage = "https://jackaudio.org";
+    license = with licenses; [
+      gpl2Plus
+      lgpl21
+    ];
+    pkgConfigModules = [ "jack" ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/misc/jackaudio/jack1.nix b/pkgs/misc/jackaudio/jack1.nix
deleted file mode 100644
index fa31d8ae5fbb..000000000000
--- a/pkgs/misc/jackaudio/jack1.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-
-  # Optional Dependencies
-  alsa-lib ? null,
-  db ? null,
-  libuuid ? null,
-  libffado ? null,
-  celt_0_7 ? null,
-
-  testers,
-}:
-
-let
-  shouldUsePkg =
-    pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
-
-  optAlsaLib = shouldUsePkg alsa-lib;
-  optDb = shouldUsePkg db;
-  optLibuuid = shouldUsePkg libuuid;
-  optLibffado = shouldUsePkg libffado;
-  optCelt = shouldUsePkg celt_0_7;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jack1";
-  version = "0.126.0";
-
-  src = fetchurl {
-    url = "https://github.com/jackaudio/jack1/releases/download/${finalAttrs.version}/jack1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-eykOnce5JirDKNQe74DBBTyXAT76y++jBHfLmypUReo=";
-  };
-
-  configureFlags = [
-    (lib.enableFeature (optLibffado != null) "firewire")
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    optAlsaLib
-    optDb
-    optLibffado
-    optCelt
-  ];
-  propagatedBuildInputs = [ optLibuuid ];
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "JACK audio connection kit";
-    homepage = "https://jackaudio.org";
-    license = with licenses; [
-      gpl2Plus
-      lgpl21
-    ];
-    pkgConfigModules = [ "jack" ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9e295488e1b..9c1cbccb0e1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15391,9 +15391,6 @@ with pkgs;
 
   image_optim = callPackage ../applications/graphics/image_optim { inherit (nodePackages) svgo; };
 
-  # using the new configuration style proposal which is unstable
-  jack1 = callPackage ../misc/jackaudio/jack1.nix { };
-
   libjack2 = jack2.override { prefix = "lib"; };
 
   jack-autoconnect = libsForQt5.callPackage ../applications/audio/jack-autoconnect { };
