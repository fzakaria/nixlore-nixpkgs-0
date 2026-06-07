From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wooting-bg-service: init at 0.4.8
Date: Sun, 07 Jun 2026 13:47:32 +0000
Message-ID: <529138.patch.72f663e926e1@nixpkgs.nixlore.dev>
In-Reply-To: <529138@nixpkgs.nixlore.dev>
References: <529138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529138/commits/72f663e926e1a11c22cfb30612dcd435f60fe862
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/wooting.nix            | 24 +++++--
 pkgs/by-name/wo/wootility/package.nix         | 26 +++++--
 .../by-name/wo/wooting-bg-service/package.nix | 70 +++++++++++++++++++
 3 files changed, 112 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/wo/wooting-bg-service/package.nix

diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
index 2408c60fae16..a911b4c3dcf3 100644
--- a/nixos/modules/hardware/wooting.nix
+++ b/nixos/modules/hardware/wooting.nix
@@ -4,11 +4,27 @@
   pkgs,
   ...
 }:
+let
+  cfg = config.hardware.wooting;
+in
 {
-  options.hardware.wooting.enable = lib.mkEnableOption "support for Wooting keyboards";
+  options.hardware.wooting = {
+    enable = lib.mkEnableOption "support for Wooting keyboards";
+    background-service.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Support for Wootility background service.
+        Don't forget to enable it in the Wootility app.
+      '';
+    };
+  };
 
-  config = lib.mkIf config.hardware.wooting.enable {
-    environment.systemPackages = [ pkgs.wootility ];
-    services.udev.packages = [ pkgs.wooting-udev-rules ];
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      pkgs.wootility
+    ]
+    ++ lib.optional cfg.background-service.enable pkgs.wooting-bg-service;
+    services.udev.packages = lib.optional pkgs.stdenv.isLinux pkgs.wooting-udev-rules;
   };
 }
diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index e41c29742542..67eeac9c5989 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -3,14 +3,29 @@
   fetchurl,
   lib,
   makeWrapper,
+  stdenv,
 }:
 
 let
   pname = "wootility";
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  sys = lib.splitString "-" stdenv.hostPlatform.system;
   version = "5.3.2";
+
+  platform = if (builtins.elemAt sys 0) == "aarch64" then "arm64" else "x64";
+  os = if (builtins.elemAt sys 1) == "darwin" then "mac" else "linux";
+
+  # In case more Linux platforms are supported in the future.
+  availablePlatforms = {
+    x86_64-linux = "sha256-XCQTVFUv5SkqQamC8uJqJ2sHqU2ap2jvkzDGjTUuWug=";
+  };
+
   src = fetchurl {
-    url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${version}.AppImage";
-    sha256 = "sha256-XCQTVFUv5SkqQamC8uJqJ2sHqU2ap2jvkzDGjTUuWug=";
+    url = "https://api.wooting.io/public/wootility/download?os=${os}&version=${version}&platform=${platform}";
+    hash = selectSystem availablePlatforms;
   };
 in
 
@@ -37,6 +52,9 @@ appimageTools.wrapType2 {
     export LC_ALL=C.UTF-8
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   extraPkgs =
     pkgs: with pkgs; [
       libxkbfile
@@ -45,12 +63,12 @@ appimageTools.wrapType2 {
   meta = {
     homepage = "https://wooting.io/wootility";
     description = "Customization and management software for Wooting keyboards";
-    platforms = lib.platforms.linux;
+    platforms = builtins.attrNames availablePlatforms;
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       sodiboo
       returntoreality
     ];
-    mainProgram = "wootility";
+    mainProgram = pname;
   };
 }
diff --git a/pkgs/by-name/wo/wooting-bg-service/package.nix b/pkgs/by-name/wo/wooting-bg-service/package.nix
new file mode 100644
index 000000000000..065754ee8a60
--- /dev/null
+++ b/pkgs/by-name/wo/wooting-bg-service/package.nix
@@ -0,0 +1,70 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  makeWrapper,
+  wootility,
+  stdenv,
+}:
+
+let
+  pname = "wooting-bg-service";
+
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  platform = lib.splitString "-" stdenv.hostPlatform.system;
+  version = "0.4.8";
+
+  # In case more Linux platforms are supported in the future.
+  availablePlatforms = {
+    x86_64-linux = "sha256-syezhx3ME5wFxLba3W6+UdrPF0DfbxCd1u+6yXCr6zI=";
+  };
+
+  src = fetchurl {
+    url = "https://api.wooting.io/public/bg-service/download-installer?target=${builtins.elemAt platform 1}&arch=${builtins.elemAt platform 0}&version=v${version}";
+    hash = selectSystem availablePlatforms;
+  };
+in
+
+appimageTools.wrapType2 {
+  inherit version pname src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -Dm444 '${contents}/Wooting Background Service.desktop' -t $out/share/applications
+      install -Dm444 '${contents}/Wooting Background Service.png' -t $out/share/icons
+      install -Dm444 ${contents}/${pname}.png -t $out/share/icons
+    '';
+
+  profile = ''
+    export LC_ALL=C.UTF-8
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      libxkbfile
+      xdg-utils
+    ];
+
+  meta = {
+    homepage = "https://wooting.io/wootility";
+    description = "Wooting's background service. Provides applinking and allows access to CPU usage, battery level, Discord mute status, etc.";
+    platforms = builtins.attrNames availablePlatforms;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      sodiboo
+      returntoreality
+    ];
+    mainProgram = pname;
+  };
+}
