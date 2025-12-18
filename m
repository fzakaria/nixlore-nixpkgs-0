From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] lxgw-fusionkai: remove to be replaced by lxgw-fonts.fusionkai
Date: Thu, 18 Dec 2025 03:55:24 +0000
Message-ID: <471872.patch.37c5e553d30f@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/37c5e553d30f58c321d12fbaff5e8b4c250793d5
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-fusionkai/package.nix | 28 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxgw-fusionkai/package.nix

diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
deleted file mode 100644
index 53e43fa9d48b..000000000000
--- a/pkgs/by-name/lx/lxgw-fusionkai/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  installFonts,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "lxgw-fusionkai";
-  version = "24.134";
-
-  src = fetchFromGitHub {
-    owner = "lxgw";
-    repo = "FusionKai";
-    rev = "v${version}";
-    hash = "sha256-pEISoFEsv8SJOGa2ud/nV1yvl8T9kakfKENu3mfYA5A=";
-  };
-
-  nativeBuildInputs = [ installFonts ];
-
-  meta = {
-    homepage = "https://github.com/lxgw/FusionKai";
-    description = "Simplified Chinese font derived from LXGW WenKai GB, iansui and Klee One";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ hellodword ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aeaff1d48527..ab6340e453ae 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1370,6 +1370,7 @@ mapAliases {
   lxde.lxsession = throw "'lxsession' has been moved to top-level. Use 'lxsession' directly"; # Added 2025-08-31
   lxde.lxtask = throw "'lxtask' has been moved to top-level. Use 'lxtask' directly"; # Added 2025-08-31
   lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
+  lxgw-fusionkai = warnAlias "'lxgw-fusionkai' has been renamed to/replaced by 'lxgw-fonts.fusionkai'" lxgw-fonts.fusionkai; # Added 2026-02-14
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
