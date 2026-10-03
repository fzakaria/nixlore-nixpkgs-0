From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] melonds: remove the PipeWire library path workaround
Date: Sat, 03 Oct 2026 14:39:36 +0000
Message-ID: <569859.patch.1ce72c8990de@nixpkgs.nixlore.dev>
In-Reply-To: <569859@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859/commits/1ce72c8990de0d8be13fdb36e1c05cbe4ddb990b
X-GitHub-Login: Zaczero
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
