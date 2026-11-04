From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: drop
Date: Wed, 04 Nov 2026 22:36:14 +0000
Message-ID: <583354.patch.cd55baef5e55@nixpkgs.nixlore.dev>
In-Reply-To: <583354@nixpkgs.nixlore.dev>
References: <583354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583354/commits/cd55baef5e5574c37bc428d0886d4f43daa4edd7
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 84 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/sl/slade-unstable/package.nix

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
deleted file mode 100644
index 88d309d7fb40..000000000000
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  which,
-  zip,
-  wxwidgets_3_2,
-  gtk3,
-  sfml_2,
-  fluidsynth,
-  curl,
-  ftgl,
-  glew,
-  lua5_5,
-  mpg123,
-  wrapGAppsHook3,
-  unstableGitUpdater,
-  libwebp,
-}:
-
-let
-  lua = lua5_5;
-in
-
-stdenv.mkDerivation {
-  pname = "slade";
-  version = "3.2.12-unstable-2026-10-15";
-
-  src = fetchFromGitHub {
-    owner = "sirjuddington";
-    repo = "SLADE";
-    rev = "4ff634d4698383a14e1ff3c1e610ed10cab666c6";
-    hash = "sha256-fIYsW4AYJXLOGUXIpb3AACAZl1UHqtEaxojiqc1Fxpo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    which
-    zip
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    wxwidgets_3_2
-    gtk3
-    sfml_2
-    fluidsynth
-    curl
-    ftgl
-    glew
-    lua
-    mpg123
-    libwebp
-  ];
-
-  cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxwidgets_3_2}/lib"
-    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"))
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix GDK_BACKEND : x11
-    )
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/sirjuddington/SLADE.git";
-  };
-
-  meta = {
-    description = "Doom editor";
-    homepage = "http://slade.mancubus.net/";
-    mainProgram = "slade";
-    license = lib.licenses.gpl2Only; # https://github.com/sirjuddington/SLADE/issues/1754
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ Gliczy ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2b61e47fb6f8..b25210bc88a6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2490,6 +2490,7 @@ mapAliases {
   skeu = throw "'skeu' has been removed as its source is unavailable"; # Added 2025-12-23
   SkypeExport = throw "'skypeexport' was removed since Skype has been shut down in May 2025"; # Added 2025-09-15
   skypeexport = throw "'skypeexport' was removed since Skype has been shut down in May 2025"; # Added 2025-09-15
+  slade-unstable = slade; # Added 2026-11-04
   sladeUnstable = slade-unstable; # Added 2025-08-26
   slic3r = throw "'slic3r' has been removed because it is unmaintained"; # Added 2025-08-26
   sloccount = throw "'sloccount' has been removed because it is unmaintained. Consider migrating to 'loccount'"; # Added 2025-05-17
