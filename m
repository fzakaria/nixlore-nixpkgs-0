From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adl: drop
Date: Sat, 15 Aug 2026 22:56:59 +0000
Message-ID: <553145.patch.a6c273d1d22a@nixpkgs.nixlore.dev>
In-Reply-To: <553145@nixpkgs.nixlore.dev>
References: <553145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553145/commits/a6c273d1d22a9fd964113f813666b9b8eb3ecf35
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Archived upstream since 2026-02-23 (https://github.com/RaitaroH/adl).
None of the animdl providers work anymore, and animdl itself has not
been updated since 2024.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/by-name/ad/adl/package.nix | 74 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adl/package.nix

diff --git a/pkgs/by-name/ad/adl/package.nix b/pkgs/by-name/ad/adl/package.nix
deleted file mode 100644
index 47fd45615e25..000000000000
--- a/pkgs/by-name/ad/adl/package.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  makeWrapper,
-  versionCheckHook,
-  animdl,
-  bashNonInteractive,
-  coreutils,
-  frece,
-  fzf,
-  getopt,
-  gnused,
-  mpv,
-  perl,
-  trackma,
-  ueberzugpp,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "adl";
-  version = "3.2.8";
-
-  src = fetchFromGitHub {
-    owner = "RaitaroH";
-    repo = "adl";
-    rev = "a40f31454de856d9e9235d6216eaf8f4296111c4";
-    hash = "sha256-Kg/iGyEdWJyoPn5lVqRCJX2eqdP1xwZqNU2RvTrhZko=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  # https://github.com/RaitaroH/adl#requirements
-  buildInputs = [
-    bashNonInteractive
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook postInstall
-
-    mkdir -p $out/bin
-    cp $src/adl $out/bin
-    wrapProgram $out/bin/adl \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          animdl
-          frece
-          fzf
-          getopt
-          gnused
-          mpv
-          perl
-          trackma
-          ueberzugpp
-        ]
-      }
-
-    runHook preInstall
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  meta = {
-    homepage = "https://github.com/RaitaroH/adl";
-    description = "Popcorn anime scraper/downloader + trackma wrapper";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ weathercold ];
-    mainProgram = "adl";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 324231ffb097..f8f510c99425 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -273,6 +273,7 @@ mapAliases {
   abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
   acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
   adjustor = throw "adjustor has been removed as it part of the 'handheld-daemon' package"; # Added 2025-11-16
+  adl = throw "'adl' has been removed as it is archived upstream"; # Added 2026-08-16
   adminer-pematon = throw "'adminer-pematon' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
   adminerneo = throw "'adminerneo' has been renamed to/replaced by 'adminneo'"; # Converted to throw 2025-10-27
   adobe-reader = throw "'adobe-reader' has been removed, as it was broken, outdated and insecure"; # Added 2025-05-31
