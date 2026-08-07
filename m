From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dosbox-x: Fix compat with FFmpeg 9
Date: Fri, 07 Aug 2026 20:00:48 +0000
Message-ID: <550298.patch.fe3a566a4ca6@nixpkgs.nixlore.dev>
In-Reply-To: <550298@nixpkgs.nixlore.dev>
References: <550298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550298/commits/fe3a566a4ca6f7a4fe6aee73e9abb5a92f92ed2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-x/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/do/dosbox-x/package.nix b/pkgs/by-name/do/dosbox-x/package.nix
index b7007d6b9197..999e7d4bd247 100644
--- a/pkgs/by-name/do/dosbox-x/package.nix
+++ b/pkgs/by-name/do/dosbox-x/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   gitUpdater,
   alsa-lib,
   autoreconfHook,
@@ -38,6 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HO5JJQHeEJYXU7TtNCXZALgqkNbIMGI+TjDwbvs5L8w=";
   };
 
+  patches = [
+    # https://github.com/joncampbell123/dosbox-x/issues/6446
+    # Remove when version > 2026.08.02
+    (fetchpatch {
+      name = "0001-dosbox-x-Fix-FFmpeg-9-compat.patch";
+      url = "https://github.com/joncampbell123/dosbox-x/commit/18062c0ffb33db35fa52ce937ce25223140c0293.patch";
+      hash = "sha256-S6DMmofFBloZFut0M3ZVAV/awG8Af9xjO2AcfVusOdg=";
+    })
+  ];
+
   # sips is unavailable in sandbox, replacing with imagemagick breaks build due to wrong Foundation propagation(?) so don't generate resolution variants
   # iconutil is unavailable, replace with png2icns from libicns
   # Patch bad hardcoded compiler
