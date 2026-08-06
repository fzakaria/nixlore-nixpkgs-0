From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtpfs: drop
Date: Thu, 06 Aug 2026 01:55:50 +0000
Message-ID: <549720.patch.960173e1a04d@nixpkgs.nixlore.dev>
In-Reply-To: <549720@nixpkgs.nixlore.dev>
References: <549720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549720/commits/960173e1a04df24765aa5d223407d32597e8a389
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtpfs/package.nix | 52 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/mt/mtpfs/package.nix

diff --git a/pkgs/by-name/mt/mtpfs/package.nix b/pkgs/by-name/mt/mtpfs/package.nix
deleted file mode 100644
index f65389f29f2d..000000000000
--- a/pkgs/by-name/mt/mtpfs/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  fuse,
-  libmtp,
-  glib,
-  libmad,
-  libid3tag,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mtpfs";
-  version = "0-unstable-2024-12-10";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  buildInputs = [
-    fuse
-    libmtp
-    glib
-    libid3tag
-    libmad
-  ];
-
-  src = fetchFromGitHub {
-    owner = "cjd";
-    repo = "mtpfs";
-    rev = "1177d6cfd8916915f5db7d9b5c6fc9e6eafae6e6";
-    hash = "sha256-/84C8FUW+7U7u7yOzVB6ROoIUKtyIBG0wdD5t53yays=";
-  };
-
-  # Use unstable version to pull in gcc-15 fix until the next release
-  # is out: https://github.com/cjd/mtpfs/pull/28
-  passthru.updateScript = unstableGitUpdater {
-  };
-
-  meta = {
-    homepage = "https://github.com/cjd/mtpfs";
-    description = "FUSE Filesystem providing access to MTP devices";
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.qknight ];
-    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/mtpfs.x86_64-darwin
-    mainProgram = "mtpfs";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 336a2e642fab..267a411e78b1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1602,6 +1602,7 @@ mapAliases {
   msalsdk-dbusclient = throw "'msalsdk-dbusclient' has been removed, as it is no longer needed by 'intune-portal'"; # Added 2026-02-11
   msgpack = throw "msgpack has been split into msgpack-c and msgpack-cxx"; # Added 2025-09-14
   msp430NewlibCross = throw "'msp430NewlibCross' has been renamed to/replaced by 'msp430Newlib'"; # Converted to throw 2025-10-27
+  mtpfs = throw "'mtpfs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-08-05
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multipass = throw "multipass was dropped since it was unmaintained."; # Added 2025-11-29
   mumps_par = throw "'mumps_par' has been renamed to/replaced by 'mumps-mpi'"; # Converted to throw 2025-10-27
