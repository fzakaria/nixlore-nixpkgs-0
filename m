From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinetd: drop
Date: Sat, 03 Jan 2026 04:37:32 +0000
Message-ID: <476499.patch.3e27c46f6351@nixpkgs.nixlore.dev>
In-Reply-To: <476499@nixpkgs.nixlore.dev>
References: <476499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476499/commits/3e27c46f6351ea58d502f7ff0c0a01b5183ed67f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinetd/package.nix            | 39 -------------------
 .../disnix/dysnomia/default.nix               |  7 +---
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 2 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/xi/xinetd/package.nix

diff --git a/pkgs/by-name/xi/xinetd/package.nix b/pkgs/by-name/xi/xinetd/package.nix
deleted file mode 100644
index 4e70749da386..000000000000
--- a/pkgs/by-name/xi/xinetd/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libtirpc,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xinetd";
-  version = "2.3.15.4";
-
-  src = fetchurl {
-    url = "https://github.com/openSUSE/xinetd/releases/download/${finalAttrs.version}/xinetd-${finalAttrs.version}.tar.xz";
-    hash = "sha256-K6pYEBC8cDYavfo38SHpKuucXOZ/mnGRPOvWk1nMllQ=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
-  buildInputs = [
-    libtirpc
-  ];
-
-  passthru.tests.nixos = nixosTests.xinetd;
-
-  meta = {
-    description = "Secure replacement for inetd";
-    platforms = lib.platforms.linux;
-    homepage = "https://github.com/openSUSE/xinetd";
-    license = lib.licenses.xinetd;
-    maintainers = with lib.maintainers; [ fgaz ];
-    mainProgram = "xinetd";
-  };
-})
diff --git a/pkgs/tools/package-management/disnix/dysnomia/default.nix b/pkgs/tools/package-management/disnix/dysnomia/default.nix
index 059a7246b63d..cae1d4ec9b90 100644
--- a/pkgs/tools/package-management/disnix/dysnomia/default.nix
+++ b/pkgs/tools/package-management/disnix/dysnomia/default.nix
@@ -17,7 +17,6 @@
   docker ? null,
   nginx ? null,
   s6-rc ? null,
-  xinetd ? null,
 
   # Configuration flags
   enableApacheWebApplication ? false,
@@ -32,7 +31,6 @@
   enableSupervisordProgram ? false,
   enableDockerContainer ? false,
   enableNginxWebApplication ? false,
-  enableXinetdService ? false,
   enableS6RCService ? false,
   enableLegacy ? false,
   catalinaBaseDir ? "/var/tomcat",
@@ -50,7 +48,6 @@ assert enableSupervisordProgram -> supervisor != null;
 assert enableDockerContainer -> docker != null;
 assert enableNginxWebApplication -> nginx != null;
 assert enableS6RCService -> s6-rc != null;
-assert enableXinetdService -> xinetd != null;
 
 stdenv.mkDerivation rec {
   pname = "dysnomia";
@@ -73,7 +70,6 @@ stdenv.mkDerivation rec {
     (if enableSupervisordProgram then "--with-supervisord" else "--without-supervisord")
     (if enableDockerContainer then "--with-docker" else "--without-docker")
     (if enableNginxWebApplication then "--with-nginx" else "--without-nginx")
-    (if enableXinetdService then "--with-xinetd" else "--without-xinetd")
     (if enableS6RCService then "--with-s6-rc" else "--without-s6-rc")
     (if stdenv.hostPlatform.isDarwin then "--with-launchd" else "--without-launchd")
     "--with-job-template=${jobTemplate}"
@@ -97,8 +93,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional enableSupervisordProgram supervisor
   ++ lib.optional enableDockerContainer docker
   ++ lib.optional enableNginxWebApplication nginx
-  ++ lib.optional enableS6RCService s6-rc
-  ++ lib.optional enableXinetdService xinetd;
+  ++ lib.optional enableS6RCService s6-rc;
 
   meta = {
     description = "Automated deployment of mutable components and services for Disnix";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a140fabc2217..5531b5b76238 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2891,6 +2891,7 @@ mapAliases {
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xflux-gui = throw "'xflux-gui' has been removed as it was unmaintained"; # Added 2025-08-22
   xhtml1 = throw "'xhtml1' has been removed because it was superseded in 2018"; # Added 2026-07-24
+  xinetd = throw "'xinetd' has been removed due to lack of maintenance upstream"; # Added 2026-10-14
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
   xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
   xkeyboardconfig = xkeyboard-config; # Added 2026-02-04
