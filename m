From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/44] kio-fuse: drop
Date: Sun, 26 Apr 2026 12:56:46 +0000
Message-ID: <513691.patch.e9296a6f144e@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/e9296a6f144ee278cb59152b49f8ee1e508ba680
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kio-fuse/package.nix | 39 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ki/kio-fuse/package.nix

diff --git a/pkgs/by-name/ki/kio-fuse/package.nix b/pkgs/by-name/ki/kio-fuse/package.nix
deleted file mode 100644
index 8c6d0863fea2..000000000000
--- a/pkgs/by-name/ki/kio-fuse/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  cmake,
-  extra-cmake-modules,
-  libsForQt5,
-  fuse3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kio-fuse";
-  version = "5.1.0";
-
-  src = fetchgit {
-    url = "https://invent.kde.org/system/kio-fuse.git";
-    hash = "sha256-xVeDNkSeHCk86L07lPVokSgHNkye2tnLoCkdw4g2Jv0=";
-    rev = "v${finalAttrs.version}";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libsForQt5.kio
-    fuse3
-  ];
-
-  meta = {
-    description = "FUSE Interface for KIO";
-    homepage = "https://invent.kde.org/system/kio-fuse";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ _1000teslas ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24d945dffaa1..16f10e475d4e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1030,6 +1030,7 @@ mapAliases {
   kgx = throw "'kgx' has been renamed to/replaced by 'gnome-console'"; # Converted to throw 2025-10-27
   khd = throw "'khd' has been removed as it has been pulled upstream"; # Added 2025-12-18
   khoj = throw "khoj has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
+  kio-fuse = throw "'kio-fuse' has been removed, as Plasma 5 has reached end of life. Use 'kdePackages.kio-fuse' for Plasma 6."; # Added 2026-05-01
   kmplayer = throw "'kmplayer' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   knot-resolver = warnAlias "'knot-resolver' is currently aliased to 'knot-resolver_5'. This will change with the knot-resolver 6 being declared as stable. Please explicitly use the 'knot-resolver_5' or 'knot-resolver_6' package until then." knot-resolver_5; # Added 2025-11-30
   kodiGBM = throw "'kodiGBM' has been renamed to/replaced by 'kodi-gbm'"; # Converted to throw 2025-10-27
