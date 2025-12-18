From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lxgw-wenkai: remove to be replaced by lxgw-fonts.wenkai-full
Date: Thu, 18 Dec 2025 03:55:26 +0000
Message-ID: <471872.patch.31f47d33d52c@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/31f47d33d52c01b5afb2a1c3a061fde34cc4efd0
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-wenkai/package.nix | 26 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxgw-wenkai/package.nix

diff --git a/pkgs/by-name/lx/lxgw-wenkai/package.nix b/pkgs/by-name/lx/lxgw-wenkai/package.nix
deleted file mode 100644
index 1d54f9892e43..000000000000
--- a/pkgs/by-name/lx/lxgw-wenkai/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  installFonts,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "lxgw-wenkai";
-  version = "1.522";
-
-  src = fetchurl {
-    url = "https://github.com/lxgw/LxgwWenKai/releases/download/v${version}/lxgw-wenkai-v${version}.tar.gz";
-    hash = "sha256-aBp31dACF146nhrw/G+iIBZMya1sFPHoQqU5h4584aQ=";
-  };
-
-  nativeBuildInputs = [ installFonts ];
-
-  meta = {
-    homepage = "https://lxgw.github.io/";
-    description = "Open-source Chinese font derived from Fontworks' Klee One";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ryanccn ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cedc851c23e0..db86f0e98be0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1372,6 +1372,7 @@ mapAliases {
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   lxgw-fusionkai = warnAlias "'lxgw-fusionkai' has been renamed to/replaced by 'lxgw-fonts.fusionkai'" lxgw-fonts.fusionkai; # Added 2026-02-14
   lxgw-neoxihei = warnAlias "'lxgw-neoxihei' has been renamed to/replaced by 'lxgw-fonts.neoxihei'" lxgw-fonts.neoxihei; # Added 2026-02-14
+  lxgw-wenkai = warnAlias "'lxgw-wenkai' has been renamed to/replaced by 'lxgw-fonts.wenkai-full'" lxgw-fonts.wenkai-full; # Added 2026-02-14
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
