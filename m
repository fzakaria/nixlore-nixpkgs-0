From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libsmartcols: drop in favor of util-linux
Date: Wed, 03 Sep 2025 20:28:27 +0000
Message-ID: <439967.patch.2e5056421265@nixpkgs.nixlore.dev>
In-Reply-To: <439967@nixpkgs.nixlore.dev>
References: <439967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439967/commits/2e5056421265a5ff704fabb7fe7747bfd50b23d4
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libsmartcols package can be replaced by the util-linux
package which is properly kept updated.
---
 pkgs/by-name/li/libsmartcols/package.nix | 50 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/li/libsmartcols/package.nix

diff --git a/pkgs/by-name/li/libsmartcols/package.nix b/pkgs/by-name/li/libsmartcols/package.nix
deleted file mode 100644
index 942b92df5b8b..000000000000
--- a/pkgs/by-name/li/libsmartcols/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  python3,
-  gtk-doc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libsmartcols";
-  version = "2.39.3";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    python3
-    gtk-doc
-  ];
-
-  src = fetchFromGitHub {
-    owner = "karelzak";
-    repo = "util-linux";
-    rev = "v${version}";
-    sha256 = "sha256-X39os2iHqSrrYP6HVHPOkuTfc6vNB3pmsOP3VjW50fI=";
-  };
-
-  configureFlags = [
-    "--disable-all-programs"
-    "--enable-libsmartcols"
-  ];
-
-  buildPhase = ''
-    make libsmartcols.la
-  '';
-
-  installTargets = [
-    "install-am"
-    "install-pkgconfigDATA"
-  ];
-
-  meta = {
-    description = "Smart column output alignment library";
-    homepage = "https://github.com/karelzak/util-linux/tree/master/libsmartcols";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ rb2k ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 70f61efe6c37..7e5791f3ab1a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1339,6 +1339,7 @@ mapAliases {
   librewolf-wayland = librewolf; # Added 2022-11-15
   libseat = throw "'libseat' has been renamed to/replaced by 'seatd'"; # Converted to throw 2024-10-17
   libsForQt515 = libsForQt5; # Added 2022-11-24
+  libsmartcols = lib.warnOnInstantiate "'util-linux' should be used instead of 'libsmartcols'" util-linux; # Added 2025-09-03
   libsoup = lib.warnOnInstantiate "‘libsoup’ has been renamed to ‘libsoup_2_4’" libsoup_2_4; # Added 2024-12-02
   libstdcxx5 = throw "libstdcxx5 is severly outdated and has been removed"; # Added 2024-11-24
   libtensorflow-bin = libtensorflow; # Added 2022-09-25
