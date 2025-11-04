From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepathy-haze: drop
Date: Tue, 04 Nov 2025 13:59:55 +0000
Message-ID: <458477.patch.583db869be08@nixpkgs.nixlore.dev>
In-Reply-To: <458477@nixpkgs.nixlore.dev>
References: <458477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458477/commits/583db869be08689b4356ac0d3cefca57a7ce8fa4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepathy-haze/package.nix | 42 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/te/telepathy-haze/package.nix

diff --git a/pkgs/by-name/te/telepathy-haze/package.nix b/pkgs/by-name/te/telepathy-haze/package.nix
deleted file mode 100644
index 56ff4ef9c293..000000000000
--- a/pkgs/by-name/te/telepathy-haze/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pidgin,
-  telepathy-glib,
-  python3,
-  glib,
-  dbus-glib,
-  pkg-config,
-  libxslt,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "telepathy-haze";
-  version = "0.8.1";
-
-  src = fetchurl {
-    url = "https://telepathy.freedesktop.org/releases/telepathy-haze/telepathy-haze-${version}.tar.gz";
-    hash = "sha256-cEvvpC7sIXPspLrAH/0AQBRmXyutRtyJSOVCM2TN4wo=";
-  };
-
-  buildInputs = [
-    glib
-    telepathy-glib
-    dbus-glib
-    pidgin
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    libxslt
-    python3
-  ];
-
-  meta = {
-    description = "Telepathy connection manager based on libpurple";
-    homepage = "https://telepathy.freedesktop.org/components/telepathy-haze/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e4071c5bcc9..9a0291c32612 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1467,6 +1467,7 @@ mapAliases {
   teamspeak5_client = throw "'teamspeak5_client' has been renamed to/replaced by 'teamspeak6-client'"; # Converted to throw 2025-10-27
   teamspeak_client = throw "'teamspeak_client' has been renamed to/replaced by 'teamspeak3'"; # Converted to throw 2025-10-27
   tegaki-zinnia-japanese = throw "'tegaki-zinnia-japanese' has been removed due to lack of maintenance"; # Added 2025-09-10
+  telepathy-haze = throw "'telepathy-haze' has been removed due to being unmaintained and broken since 2023"; # Added 2025-11-04
   temporalite = throw "'temporalite' has been removed as it is obsolete and unmaintained, please use 'temporal-cli' instead (with `temporal server start-dev`)"; # Added 2025-06-26
   temurin-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
   temurin-jre-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
