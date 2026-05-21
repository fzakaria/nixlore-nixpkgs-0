From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnaural: drop
Date: Thu, 21 May 2026 22:29:32 +0000
Message-ID: <522815.patch.7313a8a0563b@nixpkgs.nixlore.dev>
In-Reply-To: <522815@nixpkgs.nixlore.dev>
References: <522815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522815/commits/7313a8a0563bf3adf78f724086164d5a1a8c8b2a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnaural/package.nix | 50 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnaural/package.nix

diff --git a/pkgs/by-name/gn/gnaural/package.nix b/pkgs/by-name/gn/gnaural/package.nix
deleted file mode 100644
index 34c18871c155..000000000000
--- a/pkgs/by-name/gn/gnaural/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libsndfile,
-  portaudio,
-  gtk2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnaural";
-  version = "20110606";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gnaural/gnaural_${finalAttrs.version}.tar.xz";
-    hash = "sha256-0a09DUMfHEIGYuIYSBGJalBiIHIgejr/KVDXCFgKBb8=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk2
-    libsndfile
-    portaudio
-  ];
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: src/net/../gnauralnet.h:233: multiple definition of `GN_ScheduleFingerprint';
-  #     src/net/../../src/gnauralnet.h:233: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  postInstall = ''
-    mkdir -p $out/share/applications
-    substitute \
-      $out/share/gnome/apps/Multimedia/gnaural.desktop \
-      $out/share/applications/gnaural.desktop \
-      --replace \
-        "/usr/share/gnaural/pixmaps/gnaural-icon.png" \
-        "$out/share/gnaural/pixmaps/gnaural-icon.png" \
-
-    rm -rf $out/share/gnome
-  '';
-
-  meta = {
-    description = "Programmable auditory binaural-beat synthesizer";
-    homepage = "https://gnaural.sourceforge.net/";
-    license = with lib.licenses; [ gpl2Only ];
-    mainProgram = "gnaural";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fa2dd3bf642b..54c9e874c21b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -886,6 +886,7 @@ mapAliases {
   gnatcoll-xref = throw "'gnatcoll-xref' has been renamed to/replaced by 'gnatPackages.gnatcoll-xref'"; # Converted to throw 2025-10-27
   gnatcoll-zlib = throw "'gnatcoll-zlib' has been renamed to/replaced by 'gnatPackages.gnatcoll-zlib'"; # Converted to throw 2025-10-27
   gnatinspect = throw "'gnatinspect' has been renamed to/replaced by 'gnatPackages.gnatinspect'"; # Converted to throw 2025-10-27
+  gnaural = throw "'gnaural' has been removed due to lack of maintainance and relying on gtk2. Consider using 'sbagen' instead"; # Added 2026-05-22
   gnome-bluetooth_1_0 = throw "'gnome-bluetooth_1_0' has been removed as it is unmaintained upstream"; # Added 2026-03-09
   gnome-firmware-updater = throw "'gnome-firmware-updater' has been renamed to/replaced by 'gnome-firmware'"; # Converted to throw 2025-10-27
   gnome-passwordsafe = throw "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'"; # Converted to throw 2025-10-27
