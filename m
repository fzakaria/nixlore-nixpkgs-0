From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsudo: drop
Date: Tue, 03 Nov 2026 23:31:19 +0000
Message-ID: <582885.patch.dd00855af490@nixpkgs.nixlore.dev>
In-Reply-To: <582885@nixpkgs.nixlore.dev>
References: <582885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582885/commits/dd00855af490d0479e404e3cf1d9271bb553691d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/project-trident/qsudo) was
archived 1 March 2022.

The project website (https://project-trident.org/)has returned 404 or
other errors since 2023 based on a review at the Internet Archive.
---
 pkgs/by-name/qs/qsudo/package.nix | 44 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/qs/qsudo/package.nix

diff --git a/pkgs/by-name/qs/qsudo/package.nix b/pkgs/by-name/qs/qsudo/package.nix
deleted file mode 100644
index 8664489fd033..000000000000
--- a/pkgs/by-name/qs/qsudo/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libsForQt5,
-  sudo,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qsudo";
-  version = "2020.03.27";
-
-  src = fetchFromGitHub {
-    owner = "project-trident";
-    repo = "qsudo";
-    tag = "v${finalAttrs.version}";
-    sha256 = "06kg057vwkvafnk69m9rar4wih3vq4h36wbzwbfc2kndsnn47lfl";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/src-qt5";
-
-  nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libsForQt5.qtbase
-    sudo
-  ];
-
-  postPatch = ''
-    substituteInPlace qsudo.pro --replace /usr/bin $out/bin
-  '';
-
-  meta = {
-    description = "Graphical sudo utility from Project Trident";
-    mainProgram = "qsudo";
-    homepage = "https://github.com/project-trident/qsudo";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ca3dc5ade6ae..bc4244236ace 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2324,6 +2324,7 @@ mapAliases {
   qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
   qscintilla = throw "'qscintilla' has been renamed to/replaced by 'libsForQt5.qscintilla'"; # Converted to throw 2025-10-27
   qscintilla-qt6 = throw "'qscintilla-qt6' has been renamed to/replaced by 'qt6Packages.qscintilla'"; # Converted to throw 2025-10-27
+  qsudo = throw "'qsudo' has been removed because it is archived upstream since March 2022"; # Added 2026-11-03
   qsyncthingtray = throw "'qsyncthingtray' has been removed as it was unmaintained. Switch to 'syncthingtray' or 'syncthingtray-minimal'"; # Added 2026-01-29
   qt5Full = throw "qt5Full has been removed. Please use individual packages instead."; # Added 2025-10-18
   qt6ct = throw "'qt6ct' has been renamed to/replaced by 'qt6Packages.qt6ct'"; # Converted to throw 2025-10-27
