From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amoebax: init at 0.2.1
Date: Tue, 25 Nov 2025 23:38:26 +0000
Message-ID: <465087.patch.5c4dbcdb20c5@nixpkgs.nixlore.dev>
In-Reply-To: <465087@nixpkgs.nixlore.dev>
References: <465087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465087/commits/5c4dbcdb20c5397e738fc78b4b6e478b09ae1e92
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amoebax/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/am/amoebax/package.nix

diff --git a/pkgs/by-name/am/amoebax/package.nix b/pkgs/by-name/am/amoebax/package.nix
new file mode 100644
index 000000000000..fe26bd25c23c
--- /dev/null
+++ b/pkgs/by-name/am/amoebax/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchurl,
+  lib,
+  SDL,
+  SDL_image,
+  SDL_mixer,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amoebax";
+  version = "0.2.1";
+  src = fetchurl {
+    url = "https://www.emma-soft.com/games/amoebax/download/amoebax-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-cJx+ZXsyim99MxKYxiZPFyUoSJ0oyrEHxAxIPDkjQLI=";
+  };
+
+  buildInputs = [
+    SDL
+    SDL_image
+    SDL_mixer
+  ];
+
+  configureFlags = [
+    "ac_cv_file__proc_self_maps=y"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+  env.SDL_CONFIG = lib.getExe' (lib.getDev SDL) "sdl-config";
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://www.emma-soft.com/games/amoebax/";
+    description = "Cross-platform free Puyo-Puyo clone";
+    longDescription = ''
+      Amoebax is a free multi-platform match-3 puzzle game where the objective
+      is to beat your opponent in a battle by filling their grid up to the top
+      with garbage.
+
+      You can play as Kim or Tom against six cute creatures controlled by the
+      amoebas or you can play up to four players in a tournament to check out
+      who is the amoebas' master.
+    '';
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "amoebax";
+    maintainers = with lib.maintainers; [ colinsane ];
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
