From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] melonds: remove the PipeWire library path workaround
Date: Thu, 08 Oct 2026 18:09:52 +0000
Message-ID: <571813.patch.54594d9d4316@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/54594d9d4316ccd1b549b851c2537c97d0e14fe7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtMultimedia now resolves its PipeWire library directly. Remove the duplicate application wrapper provision while retaining unrelated runtime paths.
---
 pkgs/by-name/me/melonds/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 366ebf469b10..279301bd0720 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -10,7 +10,6 @@
   libarchive,
   libpcap,
   libslirp,
-  pipewire,
   pkg-config,
   qt6,
   stdenv,
@@ -71,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
       "--prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           libpcap
-          pipewire
           wayland
         ]
       }"
