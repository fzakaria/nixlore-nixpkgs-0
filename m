From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] patchage: drop
Date: Sun, 09 Aug 2026 15:06:48 +0000
Message-ID: <550819.patch.d5f7f060c6a1@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/d5f7f060c6a1b2cfc2f11e38c0a6c3ccb83e262a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/pa/patchage/package.nix | 50 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/pa/patchage/package.nix

diff --git a/pkgs/by-name/pa/patchage/package.nix b/pkgs/by-name/pa/patchage/package.nix
deleted file mode 100644
index c8aec8883951..000000000000
--- a/pkgs/by-name/pa/patchage/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  alsa-lib,
-  boost,
-  dbus-glib,
-  ganv,
-  glibmm,
-  gtkmm2,
-  libjack2,
-  pkg-config,
-  python3,
-  wafHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "patchage";
-  version = "1.0.6";
-
-  src = fetchFromGitLab {
-    owner = "drobilla";
-    repo = "patchage";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-LzN6RyF/VT4LUVeR0904BnLuNMFZjFTDu9oDIKYG2Yo=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    alsa-lib
-    boost
-    dbus-glib
-    ganv
-    glibmm
-    gtkmm2
-    libjack2
-    python3
-    wafHook
-  ];
-
-  meta = {
-    description = "Modular patch bay for Jack and ALSA systems";
-    homepage = "https://drobilla.net/software/patchage.html";
-    license = lib.licenses.lgpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.nico202 ];
-    mainProgram = "patchage";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a7a351aeec94..3482652d1d2d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1904,6 +1904,7 @@ mapAliases {
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
   pascube = throw "pascube has been merged into goverlay"; # added 2026-06-29
+  patchage = throw "'patchage' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
