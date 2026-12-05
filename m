From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smarty3-i18n: drop
Date: Sat, 05 Dec 2026 14:51:03 +0000
Message-ID: <597954.patch.bde04343bd0d@nixpkgs.nixlore.dev>
In-Reply-To: <597954@nixpkgs.nixlore.dev>
References: <597954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597954/commits/bde04343bd0df347df2d1211ba49930675aa2009
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sm/smarty3-i18n/package.nix | 30 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/sm/smarty3-i18n/package.nix

diff --git a/pkgs/by-name/sm/smarty3-i18n/package.nix b/pkgs/by-name/sm/smarty3-i18n/package.nix
deleted file mode 100644
index 28043bf20016..000000000000
--- a/pkgs/by-name/sm/smarty3-i18n/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "smarty-i18n";
-  version = "1.0";
-
-  src = fetchFromGitHub {
-    owner = "kikimosha";
-    repo = "smarty3-i18n";
-    rev = finalAttrs.version;
-    sha256 = "0rjxq4wka73ayna3hb5dxc5pgc8bw8p5fy507yc6cv2pl4h4nji2";
-  };
-
-  installPhase = ''
-    mkdir $out
-    cp block.t.php $out
-  '';
-
-  meta = {
-    description = "gettext for the smarty3 framework";
-    license = lib.licenses.lgpl21;
-    homepage = "https://github.com/kikimosha/smarty3-i18n";
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1e0b2019c444..7589ca4f265a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2591,6 +2591,7 @@ mapAliases {
   slurm-llnl = throw "'slurm-llnl' has been renamed to/replaced by 'slurm'"; # Converted to throw 2025-10-27
   smartgithg = throw "'smartgithg' has been renamed to/replaced by 'smartgit'"; # Converted to throw 2025-10-27
   smarty3 = throw "'smarty3' has been removed as it was unmaintained and had no dependents"; # Added 2026-12-05
+  smarty3-i18n = throw "'smarty3-i18n' has been removed as it was unmaintained, abandoned upstream and had no dependents"; # Added 2026-12-05
   smbnetfs = throw "'smbnetfs' has been removed as it was unmaintained. Consider migrating to gvfs"; # Added 2026-07-20
   smtube = throw "'smtube' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   snapcraft = throw "snapcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
