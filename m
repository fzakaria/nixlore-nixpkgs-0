From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] v2raya: remove obsolete v2ray dependency
Date: Tue, 18 Aug 2026 08:54:36 +0000
Message-ID: <553840.patch.dadfd02b67e6@nixpkgs.nixlore.dev>
In-Reply-To: <553840@nixpkgs.nixlore.dev>
References: <553840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553840/commits/dadfd02b67e6cfceb0ff2e30140be72e8ca86994
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI GPT-5.6-sol-fast)
---
 nixos/modules/services/networking/v2raya.nix | 14 ++++++++------
 pkgs/by-name/v2/v2raya/package.nix           |  8 +-------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index acc0a38b049f..9ffebdabef4d 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -12,20 +12,22 @@ let
 in
 
 {
+  imports = [
+    (mkRemovedOptionModule [ "services" "v2raya" "cliPackage" ] ''
+      v2rayA now exclusively uses its bundled v2raya_core binary.
+    '')
+  ];
+
   options = {
     services.v2raya = {
       enable = options.mkEnableOption "the v2rayA service";
 
       package = options.mkPackageOption pkgs "v2raya" { };
-      cliPackage = options.mkPackageOption pkgs "v2ray" {
-        example = "pkgs.xray";
-        extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
-      };
     };
   };
 
   config = mkIf config.services.v2raya.enable {
-    environment.systemPackages = [ (cfg.package.override { v2ray = cfg.cliPackage; }) ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.services.v2raya =
       let
@@ -50,7 +52,7 @@ in
 
         serviceConfig = {
           User = "root";
-          ExecStart = "${getExe (cfg.package.override { v2ray = cfg.cliPackage; })} --log-disable-timestamp";
+          ExecStart = "${getExe cfg.package} --log-disable-timestamp";
           Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
           LimitNPROC = 500;
           LimitNOFILE = 1000000;
diff --git a/pkgs/by-name/v2/v2raya/package.nix b/pkgs/by-name/v2/v2raya/package.nix
index d2d5d5878cee..dc6950501e33 100644
--- a/pkgs/by-name/v2/v2raya/package.nix
+++ b/pkgs/by-name/v2/v2raya/package.nix
@@ -11,7 +11,6 @@
   nodejs,
 
   makeWrapper,
-  v2ray,
   v2ray-geoip,
   v2ray-domain-list-community,
   nix-update-script,
@@ -105,12 +104,7 @@ buildGoModule {
       --replace-fail 'Icon=/usr/share/icons/hicolor/512x512/apps/v2raya.png' 'Icon=v2raya'
 
     wrapProgram $out/bin/v2rayA \
-      --prefix PATH ":" "${
-        lib.makeBinPath [
-          core
-          v2ray
-        ]
-      }" \
+      --prefix PATH ":" "${lib.makeBinPath [ core ]}" \
       --prefix XDG_DATA_DIRS ":" ${assetsDir}/share
   '';
 
