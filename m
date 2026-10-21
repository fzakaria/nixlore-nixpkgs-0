From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: mark as deprecated
Date: Wed, 21 Oct 2026 19:34:16 +0000
Message-ID: <576967.patch.87db73a37a94@nixpkgs.nixlore.dev>
In-Reply-To: <576967@nixpkgs.nixlore.dev>
References: <576967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576967/commits/87db73a37a94bdeb65fe3d475bf408d0487dad5f
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md        |   2 +
 nixos/modules/services/networking/unifi.nix |  11 ++-
 pkgs/by-name/un/unifi/package.nix           | 101 +++++++++++---------
 3 files changed, 66 insertions(+), 48 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1905253bf422..98f007fb8f01 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -516,6 +516,8 @@
 - Emacs can now use fonts added via `emacs.pkgs.withPackages`.
   This currently does not work on Darwin.
 
+- The standalone UniFi Network Application (`pkgs.unifi` and the `services.unifi` module) is deprecated: upstream has ended support for it, 10.6 being the final release. Using the package (e.g. by enabling `services.unifi`) now emits a deprecation warning at evaluation time. The only supported way to run a UniFi controller is the Debian-based UniFi OS, which can be self-hosted via a container; see [the tracking issue](https://github.com/NixOS/nixpkgs/issues/570927) for details.
+
 - Ceph has a vulnerability in old generated CephX keys.
   The project recommends to rotate old keys.
   This is a manual process, see https://ceph.io/en/news/blog/2026/v20-2-4-v19-2-6-combo-released
diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index ff489fe5db92..65466c2dcefa 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -3,7 +3,6 @@
   options,
   lib,
   pkgs,
-  utils,
   jdk25_headless,
   ...
 }:
@@ -31,7 +30,15 @@ let
 in
 {
   options = {
-    services.unifi.enable = lib.mkEnableOption "UniFi controller service";
+    services.unifi.enable = lib.mkEnableOption ''
+      The UniFi controller service.
+
+      **Deprecated:** upstream has ended support for the standalone UniFi
+      Network Application, 10.6 being the final release. The only supported
+      way to run the controller is the Debian-based UniFi OS, which can be
+      self-hosted via an OCI container. See
+      <https://github.com/NixOS/nixpkgs/issues/570927>.
+    '';
 
     services.unifi.jrePackage = lib.mkOption {
       type = lib.types.package;
diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index 5b8974d4d4ac..77264699c2ab 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -9,58 +9,67 @@
   jdk25_headless,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "unifi-controller";
-  version = "10.6.111";
+lib.warnOnInstantiate
+  ''
+    The standalone UniFi Network Application (`unifi`) is deprecated: upstream
+    has ended support for it, 10.6 is the final release. The only supported way
+    to run the controller is the Debian-based UniFi OS, which can be self-hosted
+    via an OCI container. See <https://github.com/NixOS/nixpkgs/issues/570927>.
+  ''
+  (
+    stdenv.mkDerivation (finalAttrs: {
+      pname = "unifi-controller";
+      version = "10.6.111";
 
-  # See https://community.ui.com/releases or https://www.ui.com/download/unifi.
-  #
-  # When upgrading, make sure we don't need to bump `passthru.jrePackage` below
-  # as well.
-  src = fetchurl {
-    url = "https://dl.ui.com/unifi/${finalAttrs.version}/unifi_sysvinit_all.deb";
-    hash = "sha256-eUhUGo4SRh1M0G6AT2O2HcwF8cJGe0pioXuL22auA2I=";
-  };
+      # See https://community.ui.com/releases or https://www.ui.com/download/unifi.
+      #
+      # When upgrading, make sure we don't need to bump `passthru.jrePackage` below
+      # as well.
+      src = fetchurl {
+        url = "https://dl.ui.com/unifi/${finalAttrs.version}/unifi_sysvinit_all.deb";
+        hash = "sha256-eUhUGo4SRh1M0G6AT2O2HcwF8cJGe0pioXuL22auA2I=";
+      };
 
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
+      nativeBuildInputs = [
+        dpkg
+        autoPatchelfHook
+      ];
 
-  buildInputs = [
-    stdenv.cc.cc.lib
-    systemd
-  ];
+      buildInputs = [
+        stdenv.cc.cc.lib
+        systemd
+      ];
 
-  installPhase = ''
-    runHook preInstall
+      installPhase = ''
+        runHook preInstall
 
-    mkdir -p $out
-    cp -ar usr/lib/unifi/{dl,lib,webapps} $out
+        mkdir -p $out
+        cp -ar usr/lib/unifi/{dl,lib,webapps} $out
 
-    runHook postInstall
-  '';
+        runHook postInstall
+      '';
 
-  passthru = {
-    jrePackage = jdk25_headless;
+      passthru = {
+        jrePackage = jdk25_headless;
 
-    tests = {
-      inherit (nixosTests) unifi;
-    };
-  };
+        tests = {
+          inherit (nixosTests) unifi;
+        };
+      };
 
-  meta = {
-    homepage = "https://www.ui.com";
-    description = "Controller for Ubiquiti UniFi access points";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      globin
-      patryk27
-    ];
-  };
-})
+      meta = {
+        homepage = "https://www.ui.com";
+        description = "Controller for Ubiquiti UniFi access points";
+        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+        license = lib.licenses.unfree;
+        platforms = [
+          "x86_64-linux"
+          "aarch64-linux"
+        ];
+        maintainers = with lib.maintainers; [
+          globin
+          patryk27
+        ];
+      };
+    })
+  )
