From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] angband: autoupdate & minor improvements
Date: Sat, 03 Jan 2026 11:12:44 +0000
Message-ID: <476555.patch.1c77f48b08f7@nixpkgs.nixlore.dev>
In-Reply-To: <476555@nixpkgs.nixlore.dev>
References: <476555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476555/commits/1c77f48b08f7ee4573921b1ecd2578585de0ff23
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angband/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/an/angband/package.nix b/pkgs/by-name/an/angband/package.nix
index 13065d826779..d11d8f523ca3 100644
--- a/pkgs/by-name/an/angband/package.nix
+++ b/pkgs/by-name/an/angband/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  nix-update-script,
   ncurses5,
   enableSdl2 ? false,
   SDL2,
@@ -22,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XH2FUTJJaH5TqV2UD1CKKAXE4CRAb6zfg1UQ79a15k0=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     ncurses5
@@ -33,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
   ];
 
+  enableParallelBuilding = true;
+
   configureFlags = lib.optional enableSdl2 "--enable-sdl2";
 
   installFlags = [ "bindir=$(out)/bin" ];
@@ -42,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Single-player roguelike dungeon exploration game";
     mainProgram = "angband";
     maintainers = [ lib.maintainers.kenran ];
+    changelog = "https://github.com/angband/angband/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
   };
