From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] prboom-plus: remove
Date: Sun, 14 Sep 2025 09:27:01 +0000
Message-ID: <442867.patch.25229a538ed4@nixpkgs.nixlore.dev>
In-Reply-To: <442867@nixpkgs.nixlore.dev>
References: <442867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442867/commits/25229a538ed4775e089d98eb7f0b78e4c8ca79c1
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prboom-plus/package.nix | 63 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prboom-plus/package.nix

diff --git a/pkgs/by-name/pr/prboom-plus/package.nix b/pkgs/by-name/pr/prboom-plus/package.nix
deleted file mode 100644
index 9367745fc611..000000000000
--- a/pkgs/by-name/pr/prboom-plus/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  SDL2,
-  SDL2_mixer,
-  SDL2_image,
-  SDL2_net,
-  fluidsynth,
-  soundfont-fluid,
-  portmidi,
-  dumb,
-  libvorbis,
-  libmad,
-  pcre,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "prboom-plus";
-  version = "2.6.66";
-
-  src = fetchFromGitHub {
-    owner = "coelckers";
-    repo = "prboom-plus";
-    rev = "v${version}";
-    sha256 = "sha256-moU/bZ2mS1QfKPP6HaAwWP1nRNZ4Ue5DFl9zBBrJiHw=";
-  };
-
-  sourceRoot = "${src.name}/prboom2";
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_mixer
-    SDL2_image
-    SDL2_net
-    fluidsynth
-    portmidi
-    dumb
-    libvorbis
-    libmad
-    pcre
-  ];
-
-  # Fixes impure path to soundfont
-  prePatch = ''
-    substituteInPlace src/m_misc.c --replace \
-      "/usr/share/sounds/sf3/default-GM.sf3" \
-      "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/coelckers/prboom-plus";
-    description = "Advanced, Vanilla-compatible Doom engine based on PrBoom";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.ashley ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4da52440e64d..69fe31099a0b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2042,6 +2042,7 @@ mapAliases {
   polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
   poppler_utils = poppler-utils; # Added 2025-02-27
   powerline-rs = throw "'powerline-rs' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
+  prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   premake3 = throw "'premake3' has been removed since it is unmaintained. Consider using 'premake' instead"; # Added 2025-05-10
   prismlauncher-qt5 = throw "'prismlauncher-qt5' has been removed from nixpkgs. Please use 'prismlauncher'"; # Added 2024-04-20
   prismlauncher-qt5-unwrapped = throw "'prismlauncher-qt5-unwrapped' has been removed from nixpkgs. Please use 'prismlauncher-unwrapped'"; # Added 2024-04-20
