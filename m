From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lxgw-wenkai-tc: remove to be replaced by lxgw-fonts.wenkai-tc-full
Date: Thu, 18 Dec 2025 03:55:28 +0000
Message-ID: <471872.patch.82081ab71195@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872/commits/82081ab7119577166f5ba1fe414340bcfe3e56e5
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-wenkai-tc/package.nix | 25 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxgw-wenkai-tc/package.nix

diff --git a/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix b/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix
deleted file mode 100644
index 45b22e7ea2bd..000000000000
--- a/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  lib,
-  installFonts,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "lxgw-wenkai-tc";
-  version = "1.522";
-  src = fetchurl {
-    url = "https://github.com/lxgw/LxgwWenKaiTC/releases/download/v${version}/lxgw-wenkai-tc-v${version}.tar.gz";
-    hash = "sha256-E2Z13IOaWwdsAPnHFsYQ2B/d3dhXP4duvdaYO/4PCfg=";
-  };
-
-  nativeBuildInputs = [ installFonts ];
-
-  meta = {
-    homepage = "https://github.com/lxgw/LxgwWenKaiTC";
-    description = "Traditional Chinese Edition of LXGW WenKai";
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ lebensterben ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1446e40932b5..6445de3514ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1374,6 +1374,7 @@ mapAliases {
   lxgw-neoxihei = warnAlias "'lxgw-neoxihei' has been renamed to/replaced by 'lxgw-fonts.neoxihei'" lxgw-fonts.neoxihei; # Added 2026-02-14
   lxgw-wenkai = warnAlias "'lxgw-wenkai' has been renamed to/replaced by 'lxgw-fonts.wenkai-full'" lxgw-fonts.wenkai-full; # Added 2026-02-14
   lxgw-wenkai-screen = warnAlias "'lxgw-wenkai-screen' has been renamed to/replaced by 'lxgw-fonts.wenkai-screen'" lxgw-fonts.wenkai-screen; # Added 2026-02-14
+  lxgw-wenkai-tc = warnAlias "'lxgw-wenkai-tc' has been renamed to/replaced by 'lxgw-fonts.wenkai-tc-full'" lxgw-fonts.wenkai-tc-full; # Added 2026-02-14
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
