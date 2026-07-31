From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] cliairplay: drop
Date: Fri, 31 Jul 2026 10:02:33 +0000
Message-ID: <547702.patch.74a136496f32@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/74a136496f32a6ff64f62b17bccd4b0b34f33d68
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliairplay/package.nix | 72 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/cl/cliairplay/package.nix

diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
deleted file mode 100644
index c357c16d8284..000000000000
--- a/pkgs/by-name/cl/cliairplay/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  autoreconfHook,
-  bison,
-  curl,
-  fetchFromGitHub,
-  ffmpeg-headless,
-  flex,
-  gperf,
-  json_c,
-  libconfuse,
-  libevent,
-  libgcrypt,
-  libgpg-error,
-  libplist,
-  libsodium,
-  libunistring,
-  libuuid,
-  libxml2,
-  pkg-config,
-  stdenv,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "cliairplay";
-  # see the beginning of configure.ac for the upstream version number
-  version = "1.5-unstable-2026-05-03";
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "cliairplay";
-    # we try to closely match the commit used in the last music-assistant release from
-    # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
-    rev = "6aeceb49e4e37d044f09be9369b082fc26bcfa19";
-    fetchSubmodules = true;
-    hash = "sha256-Z2LzRhtQpuXPK6KibnxCqP0V6CulzkwNVHX1V7AFnDA=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    flex
-    gperf
-    pkg-config
-  ];
-
-  buildInputs = [
-    curl
-    ffmpeg-headless
-    json_c
-    libconfuse
-    libevent
-    libgcrypt
-    libgpg-error
-    libplist
-    libsodium
-    libunistring
-    libuuid
-    libxml2
-    zlib
-  ];
-
-  meta = {
-    description = "Command line interface for audio streaming to AirPlay 2 devices";
-    homepage = "https://github.com/music-assistant/cliairplay";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    mainProgram = "cliap2";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aa4fae041125..7e515bfe51d4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -568,6 +568,7 @@ mapAliases {
   claude-code-bin = warnAlias "'claude-code-bin' has been merged into 'claude-code'" claude-code; # Added 2026-04-18
   clearlyU = clearly-u; # Added 2026-02-08
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
+  cliairplay = throw "'cliairplay' has been removed because Music-Assistant switched fully to airplay-cli"; # Added 2026-07-31
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
   clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   clipgrab = throw "'clipgrab' has been removed, as it was unmaintained in nixpkgs since 2022 and depended on vulnerable qt5 webengine."; # Added 2026-02-11
