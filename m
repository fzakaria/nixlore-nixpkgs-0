From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdhomerun-config-gui: drop
Date: Sun, 30 Aug 2026 01:52:19 +0000
Message-ID: <557875.patch.804057e2a80e@nixpkgs.nixlore.dev>
In-Reply-To: <557875@nixpkgs.nixlore.dev>
References: <557875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557875/commits/804057e2a80e9c4a61bf52e3825ae0ebaed1388d
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hd/hdhomerun-config-gui/package.nix       | 42 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/hd/hdhomerun-config-gui/package.nix

diff --git a/pkgs/by-name/hd/hdhomerun-config-gui/package.nix b/pkgs/by-name/hd/hdhomerun-config-gui/package.nix
deleted file mode 100644
index b9388f958137..000000000000
--- a/pkgs/by-name/hd/hdhomerun-config-gui/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libhdhomerun,
-  pkg-config,
-  gtk2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hdhomerun-config-gui";
-  version = "20250506";
-
-  src = fetchurl {
-    url = "https://download.silicondust.com/hdhomerun/hdhomerun_config_gui_${finalAttrs.version}.tgz";
-    sha256 = "sha256-bmAdPR5r2mKCncQSSHZ6GYtAk3scHpatnmXGy+a/654=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk2
-    libhdhomerun
-  ];
-
-  configureFlags = [ "CPPFLAGS=-I${libhdhomerun}/include/hdhomerun" ];
-  makeFlags = [ "SUBDIRS=src" ];
-
-  installPhase = ''
-    runHook preInstall
-    install -vDm 755 src/hdhomerun_config_gui $out/bin/hdhomerun_config_gui
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "GUI for configuring Silicondust HDHomeRun TV tuners";
-    homepage = "https://www.silicondust.com/support/linux";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.louisdk1 ];
-    mainProgram = "hdhomerun_config_gui";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 30ba639b6469..763ca0d8eb7a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1110,6 +1110,7 @@ mapAliases {
   haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxor-news = throw "'haxor-news' has been removed as it is unmaintained"; # Added 2026-06-16
+  hdhomerun-config-gui = throw "'hdhomerun-config-gui' has been removed as its support was discontinued: https://forum.silicondust.com/forum/viewtopic.php?p=399766#p399766"; # Added 2026-08-30
   helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
   heptabase = throw "'heptabase' bas been removed due to lack of maintenance."; # Added 2026-05-31
   hexchat = throw "'hexchat' has been removed due to being archived upstream and relying on gtk2."; # Added 2026-07-28
