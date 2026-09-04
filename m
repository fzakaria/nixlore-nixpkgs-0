From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gshogi: drop
Date: Fri, 04 Sep 2026 08:05:44 +0000
Message-ID: <559789.patch.d6200775be46@nixpkgs.nixlore.dev>
In-Reply-To: <559789@nixpkgs.nixlore.dev>
References: <559789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559789/commits/d6200775be464620cab1a8926538b7a6ffdaf3b5
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declared it no longer developed: https://github.com/johncheetham/gshogi
---
 pkgs/by-name/gs/gshogi/package.nix | 56 ------------------------------
 1 file changed, 56 deletions(-)
 delete mode 100644 pkgs/by-name/gs/gshogi/package.nix

diff --git a/pkgs/by-name/gs/gshogi/package.nix b/pkgs/by-name/gs/gshogi/package.nix
deleted file mode 100644
index 81c7d0f55490..000000000000
--- a/pkgs/by-name/gs/gshogi/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gobject-introspection,
-  gtk3,
-  python3,
-  wrapGAppsHook3,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "gshogi";
-  version = "0.5.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "johncheetham";
-    repo = "gshogi";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-EPOIYPSFAhilxuZeYfuZ4Cd29ReJs/E4KNF5/lyzbxs=";
-  };
-
-  doCheck = false; # no tests available
-
-  buildInputs = [
-    gtk3
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
-
-  dependencies = with python3.pkgs; [
-    pygobject3
-    pycairo
-  ];
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = {
-    homepage = "http://johncheetham.com/projects/gshogi/";
-    description = "Graphical implementation of the Shogi board game, also known as Japanese Chess";
-    mainProgram = "gshogi";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-})
