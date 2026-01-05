From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.scummvm: fix build with GCC 15
Date: Mon, 05 Jan 2026 14:51:53 +0000
Message-ID: <477178.patch.226ae141f95e@nixpkgs.nixlore.dev>
In-Reply-To: <477178@nixpkgs.nixlore.dev>
References: <477178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477178/commits/226ae141f95e0321cb401545eb29e5fdeef902ec
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename index/rindex functions in bundled libfaad to avoid conflict
with glibc's string.h declarations.
---
 pkgs/applications/emulators/libretro/cores/scummvm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/emulators/libretro/cores/scummvm.nix b/pkgs/applications/emulators/libretro/cores/scummvm.nix
index acd4315d0ed5..fe52e890a40b 100644
--- a/pkgs/applications/emulators/libretro/cores/scummvm.nix
+++ b/pkgs/applications/emulators/libretro/cores/scummvm.nix
@@ -50,6 +50,9 @@ mkLibretroCore {
     cp -a ${libretro-deps-src}/* deps/libretro-deps
     chmod -R u+w deps/
 
+    # Fix conflicts with glibc index/rindex functions
+    sed -i 's/\bindex\b/faad_index/g; s/\brindex\b/faad_rindex/g' deps/libretro-deps/libfaad/libfaad/common.h
+
     patchShebangs ./scripts/*
   '';
 
