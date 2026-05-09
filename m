From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xf86-input-cmt: drop
Date: Sat, 09 May 2026 16:30:41 +0000
Message-ID: <518434.patch.dae561892e80@nixpkgs.nixlore.dev>
In-Reply-To: <518434@nixpkgs.nixlore.dev>
References: <518434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518434/commits/dae561892e802a8c4b38331b403e16e550b0ccfe
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xf86-input-cmt has been broken since December 2024 [1] [2] and has seen
no upstream changes since December 2015 [3].

[1] https://hydra.nixos.org/job/nixpkgs/unstable/xf86-input-cmt.x86_64-linux/all
[2] https://hydra.nixos.org/job/nixpkgs/unstable/xf86_input_cmt.x86_64-linux/all
[3] https://github.com/hugegreenbug/xf86-input-cmt
---
 pkgs/by-name/xf/xf86-input-cmt/package.nix | 48 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/xf/xf86-input-cmt/package.nix

diff --git a/pkgs/by-name/xf/xf86-input-cmt/package.nix b/pkgs/by-name/xf/xf86-input-cmt/package.nix
deleted file mode 100644
index 75a7501dd390..000000000000
--- a/pkgs/by-name/xf/xf86-input-cmt/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  xorg-server,
-  xorgproto,
-  util-macros,
-  libgestures,
-  libevdevc,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xf86-input-cmt";
-  version = "2.0.2";
-  src = fetchFromGitHub {
-    owner = "hugegreenbug";
-    repo = "xf86-input-cmt";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1cnwf518nc0ybc1r3rsgc1gcql1k3785khffv0i4v3akrm9wdw98";
-  };
-
-  postPatch = ''
-    patchShebangs ./apply_patches.sh
-    ./apply_patches.sh
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    xorg-server
-    xorgproto
-    util-macros
-    libgestures
-    libevdevc
-  ];
-
-  configureFlags = [
-    "--with-sdkdir=${placeholder "out"}"
-  ];
-
-  meta = {
-    description = "Chromebook touchpad driver";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-    homepage = "https://www.github.com/hugegreenbug/xf86-input-cmt";
-    maintainers = with lib.maintainers; [ kcalvinalvin ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403b2b4aa6ed..9d462edeaa71 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2241,6 +2241,7 @@ mapAliases {
     use the reference implementation 'xdg-terminal-exec' instead.
   " xdg-terminal-exec; # Added 2026-01-14
   xdragon = throw "'xdragon' has been renamed to/replaced by 'dragon-drop'"; # Converted to throw 2025-10-27
+  xf86-input-cmt = throw "'xf86-input-cmt' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-09
   xf86_input_cmt = xf86-input-cmt; # Added 2025-12-12
   xf86_input_wacom = xf86-input-wacom; # Added 2025-12-12
   xf86_video_nested = xf86-video-nested; # added 2026-01-13
