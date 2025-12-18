From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lxgw-neoxihei: remove to be replaced by lxgw-fonts.neoxihei
Date: Thu, 18 Dec 2025 03:55:25 +0000
Message-ID: <471872.patch.5a96916de29e@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/5a96916de29eae020c3eba8232bc6f740fa3d434
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-neoxihei/package.nix | 33 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxgw-neoxihei/package.nix

diff --git a/pkgs/by-name/lx/lxgw-neoxihei/package.nix b/pkgs/by-name/lx/lxgw-neoxihei/package.nix
deleted file mode 100644
index 6a76a110fc1b..000000000000
--- a/pkgs/by-name/lx/lxgw-neoxihei/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchurl,
-  stdenvNoCC,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "lxgw-neoxihei";
-  version = "1.301";
-
-  src = fetchurl {
-    url = "https://github.com/lxgw/LxgwNeoXiHei/releases/download/v${version}/LXGWNeoXiHei.ttf";
-    hash = "sha256-C/M5Dl94L83vB7TzREdx6dBms9aHPQfgdWEyjvtvS00=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 $src $out/share/fonts/truetype/LXGWNeoXiHei.ttf
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Simplified Chinese sans-serif font derived from IPAex Gothic";
-    homepage = "https://github.com/lxgw/LxgwNeoXiHei";
-    license = lib.licenses.ipa;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ zendo ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ab6340e453ae..cedc851c23e0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1371,6 +1371,7 @@ mapAliases {
   lxde.lxtask = throw "'lxtask' has been moved to top-level. Use 'lxtask' directly"; # Added 2025-08-31
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   lxgw-fusionkai = warnAlias "'lxgw-fusionkai' has been renamed to/replaced by 'lxgw-fonts.fusionkai'" lxgw-fonts.fusionkai; # Added 2026-02-14
+  lxgw-neoxihei = warnAlias "'lxgw-neoxihei' has been renamed to/replaced by 'lxgw-fonts.neoxihei'" lxgw-fonts.neoxihei; # Added 2026-02-14
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
