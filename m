From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sfrotz: merge with frotz
Date: Fri, 21 Nov 2025 19:42:35 +0000
Message-ID: <463841.patch.c211ce762616@nixpkgs.nixlore.dev>
In-Reply-To: <463841@nixpkgs.nixlore.dev>
References: <463841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463841/commits/c211ce762616f30d860be2acf12d21a34908422a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sf/sfrotz/package.nix | 73 +-----------------------------
 1 file changed, 1 insertion(+), 72 deletions(-)

diff --git a/pkgs/by-name/sf/sfrotz/package.nix b/pkgs/by-name/sf/sfrotz/package.nix
index 65f2359513ec..83a4b10dfc3c 100644
--- a/pkgs/by-name/sf/sfrotz/package.nix
+++ b/pkgs/by-name/sf/sfrotz/package.nix
@@ -1,72 +1 @@
-{
-  fetchFromGitLab,
-  freetype,
-  libao,
-  libjpeg,
-  libmodplug,
-  libpng,
-  libsamplerate,
-  libsndfile,
-  libvorbis,
-  pkg-config,
-  SDL2,
-  SDL2_mixer,
-  lib,
-  stdenv,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sfrotz";
-  version = "2.54";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.com";
-    owner = "DavidGriffith";
-    repo = "frotz";
-    rev = finalAttrs.version;
-    hash = "sha256-GvGxojD8d5GVy/d8h3q6K7KJroz2lsKbfE0F0acjBl8=";
-  };
-
-  buildInputs = [
-    freetype
-    libao
-    libjpeg
-    libmodplug
-    libpng
-    libsamplerate
-    libsndfile
-    libvorbis
-    SDL2
-    SDL2_mixer
-    zlib
-  ];
-  nativeBuildInputs = [ pkg-config ];
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-  buildPhase = "make sdl";
-  installTargets = [ "install_sfrotz" ];
-
-  meta = {
-    description = "Interpreter for Infocom and other Z-Machine games (SDL interface)";
-    mainProgram = "sfrotz";
-    longDescription = ''
-      Frotz is a Z-Machine interpreter. The Z-machine is a virtual machine
-      designed by Infocom to run all of their text adventures. It went through
-      multiple revisions during the lifetime of the company, and two further
-      revisions (V7 and V8) were created by Graham Nelson after the company's
-      demise. The specification is now quite well documented; this version of
-      Frotz supports version 1.0.
-
-      This version of Frotz fully supports all these versions of the Z-Machine
-      including the graphical version 6. Graphics and sound are created through
-      the use of the SDL libraries. AIFF sound effects and music in MOD and OGG
-      formats are supported when packaged in Blorb container files or optionally
-      from individual files.
-    '';
-    homepage = "https://davidgriffith.gitlab.io/frotz/";
-    changelog = "https://gitlab.com/DavidGriffith/frotz/-/raw/${finalAttrs.version}/NEWS";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ddelabru ];
-    platforms = lib.platforms.linux;
-  };
-})
+{ frotz }: frotz.override { frontend = "sdl"; }
