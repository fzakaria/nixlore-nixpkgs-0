From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] vocproc: drop
Date: Sun, 09 Aug 2026 15:06:52 +0000
Message-ID: <550819.patch.8b83d21ab7bf@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/8b83d21ab7bf3834392cd016172cd9f0074d34fa
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/vo/vocproc/package.nix | 41 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/vo/vocproc/package.nix

diff --git a/pkgs/by-name/vo/vocproc/package.nix b/pkgs/by-name/vo/vocproc/package.nix
deleted file mode 100644
index 1f5683076942..000000000000
--- a/pkgs/by-name/vo/vocproc/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  pkg-config,
-  lv2,
-  fftw,
-  lv2-cpp-tools,
-  gtkmm2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vocproc";
-  version = "0.2.1";
-
-  src = fetchzip {
-    url = "https://hyperglitch.com/files/vocproc/vocproc-${finalAttrs.version}.default.tar.gz";
-    sha256 = "07a1scyz14mg2jdbw6fpv4qg91zsw61qqii64n9qbnny9d5pn8n2";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    lv2
-    fftw
-    lv2-cpp-tools
-    gtkmm2
-  ];
-
-  makeFlags = [
-    "INSTALL_DIR=$(out)/lib/lv2"
-  ];
-
-  meta = {
-    homepage = "https://hyperglitch.com/dev/VocProc";
-    description = "LV2 plugin for pitch shifting (with or without formant correction), vocoding, automatic pitch correction and harmonizing of singing voice (harmonizer)";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.michalrus ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50458414112b..af07103b6d92 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2540,6 +2540,7 @@ mapAliases {
   vkdt-wayland = throw "'vkdt-wayland' has been renamed to/replaced by 'vkdt'"; # Converted to throw 2025-10-27
   vmfs-tools = throw "'vmfs-tools' has been removed as it depends on unsupported fuse2 and is unmaintained upstream"; # Added 2026-06-07
   vncdo = warnAlias "'vncdo' has been renamed to 'vncdotool'" vncdotool; # Added 2026-06-30
+  vocproc = throw "'vocproc' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   vokoscreen = throw "'vokoscreen' has been replaced by vokoscreen-ng"; # Added 2025-10-21
   volk_2 = throw "'volk_2' has been removed after not being used by any package for a long time"; # Added 2025-10-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream. Consider using 'rumno' instead."; # Added 2024-12-04
