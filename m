From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwc: drop
Date: Fri, 04 Sep 2026 01:05:41 +0000
Message-ID: <559713.patch.ffc1eb79f82f@nixpkgs.nixlore.dev>
In-Reply-To: <559713@nixpkgs.nixlore.dev>
References: <559713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559713/commits/ffc1eb79f82f2930404f89937316befaa51441a2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwc/package.nix | 56 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/gw/gwc/package.nix

diff --git a/pkgs/by-name/gw/gwc/package.nix b/pkgs/by-name/gw/gwc/package.nix
deleted file mode 100644
index 03b8bdfe0e76..000000000000
--- a/pkgs/by-name/gw/gwc/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  alsa-lib,
-  libpulseaudio,
-  gtk2,
-  hicolor-icon-theme,
-  libsndfile,
-  fftw,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gwc";
-  version = "0.22-07";
-
-  src = fetchFromGitHub {
-    owner = "AlisterH";
-    repo = "gwc";
-    rev = finalAttrs.version;
-    sha256 = "sha256-fOUFaJarqL++0PtkphyqjrG96POlP9hqGH5pbCzYSMw=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libpulseaudio
-    gtk2
-    hicolor-icon-theme
-    libsndfile
-    fftw
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=implicit-function-declaration"
-    "-Wno-error=int-conversion"
-    "-Wno-error=incompatible-pointer-types"
-  ];
-
-  enableParallelBuilding = false; # Fails to generate machine.h in time.
-
-  meta = {
-    description = "GUI application for removing noise (hiss, pops and clicks) from audio files";
-    homepage = "https://github.com/AlisterH/gwc/";
-    changelog = "https://github.com/AlisterH/gwc/blob/${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3fccd3b0d34a..82cf65aa5c34 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1109,6 +1109,7 @@ mapAliases {
   gupnp = throw "'gupnp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using 'gupnp_1_6' instead"; # Added 2026-06-07
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
   gvolicon = throw "'gvolicon' has been removed because upstream archived the project in January 2018."; # Added 2026-09-02
+  gwc = throw "'gwc' has been removed, as it relies on gtk2"; # Added 2026-09-03
   gwrap = warnAlias "The 'gwrap' alias has been removed. The correct name of the package is 'g-wrap'" g-wrap; # Added 2026-01-25
   gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
   gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
