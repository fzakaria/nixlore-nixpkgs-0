From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steghide: drop
Date: Sun, 01 Nov 2026 13:07:10 +0000
Message-ID: <581747.patch.94f5adca9fc8@nixpkgs.nixlore.dev>
In-Reply-To: <581747@nixpkgs.nixlore.dev>
References: <581747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581747/commits/94f5adca9fc824309e1c61bc84a665e7e0940103
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steghide/package.nix | 51 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/st/steghide/package.nix

diff --git a/pkgs/by-name/st/steghide/package.nix b/pkgs/by-name/st/steghide/package.nix
deleted file mode 100644
index c2cfe781d84e..000000000000
--- a/pkgs/by-name/st/steghide/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  libjpeg,
-  libmcrypt,
-  libmhash,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "steghide";
-  version = "0.5.1.1";
-
-  src = fetchFromGitHub {
-    owner = "museoa";
-    repo = "steghide";
-    rev = finalAttrs.version;
-    hash = "sha256-uUXEipIUfu9AbG7Ekz+25JkWSEGzqA7sJHZqezLzUto=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    libjpeg
-    libmcrypt
-    libmhash
-    zlib
-  ];
-
-  postPatch = ''
-    cd src
-  '';
-
-  # std::binary_function and std::unary_function has been removed in c++17
-  makeFlags = lib.optionals stdenv.cc.isClang [
-    "CXXFLAGS=-D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY_FUNCTION"
-  ];
-
-  meta = {
-    homepage = "https://github.com/museoa/steghide";
-    description = "Open source steganography program";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; unix;
-    mainProgram = "steghide";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e0e9acfa280a..ea6583aaea09 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2573,6 +2573,7 @@ mapAliases {
   steamPackages.steam-fhsenv = throw "'steamPackages.steam-fhsenv' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steam-fhsenv-small = throw "'steamPackages.steam-fhsenv-small' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steamcmd = throw "'steamPackages.steamcmd' has been renamed to/replaced by 'steamcmd'"; # Converted to throw 2025-10-27
+  steghide = throw "'steghide' has been removed because its upstream is no longer available"; # Added 2026-11-01
   stilo-themes = throw "'stilo-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   storeBackup = storebackup; # Added 2026-07-05
   StormLib = throw "'StormLib' has been renamed to/replaced by 'stormlib'"; # Converted to throw 2025-10-27
