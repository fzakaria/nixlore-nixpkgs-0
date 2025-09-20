From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-music: drop
Date: Sat, 20 Sep 2025 18:30:21 +0000
Message-ID: <444729.patch.759058bd4512@nixpkgs.nixlore.dev>
In-Reply-To: <444729@nixpkgs.nixlore.dev>
References: <444729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444729/commits/759058bd4512aa44c43ead9b134214e6905fc28f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream end-of-maintenance announcement (2024-12-24)](https://sumnerevans.com/posts/projects/sublime-music-eom/)
---
 doc/release-notes/rl-2511.section.md      |   2 +
 pkgs/by-name/su/sublime-music/package.nix | 109 ----------------------
 pkgs/top-level/aliases.nix                |   1 +
 3 files changed, 3 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/su/sublime-music/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2ae1b246f392..719570cee967 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -87,6 +87,8 @@
 
 - `purple-matrix` has been removed, since it has been unmaintained since April 2022 and upstream does not recommend using it anymore.
 
+- `sublime-music` has been removed because upstream has announced it is no longer maintained. Upstream suggests using `supersonic` instead.
+
 - The default Android NDK version has been raised to 27, and the default SDK version to 35.
   NDK 21–26 have been removed, as they are end‐of‐life.
 
diff --git a/pkgs/by-name/su/sublime-music/package.nix b/pkgs/by-name/su/sublime-music/package.nix
deleted file mode 100644
index 9084a747b94e..000000000000
--- a/pkgs/by-name/su/sublime-music/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  gobject-introspection,
-  gtk3,
-  pango,
-  wrapGAppsHook3,
-  chromecastSupport ? false,
-  serverSupport ? false,
-  keyringSupport ? true,
-  notifySupport ? true,
-  libnotify,
-  networkSupport ? true,
-  networkmanager,
-  fetchpatch,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "sublime-music";
-  version = "0.12.0-unstable-2024-01-06";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sublime-music";
-    repo = "sublime-music";
-    rev = "0b4ba69a7ff7ad2dfcb0a264587921f323030766";
-    hash = "sha256-NoJ50n/AjM738ebQ/Wccwp2l0sC3VBvKovJvDhDa5SU=";
-  };
-
-  patches = [
-    # Fix loadfile command https://github.com/sublime-music/sublime-music/pull/461
-    (fetchpatch {
-      url = "https://github.com/sublime-music/sublime-music/commit/1d107fec2ac7f83e0c49bab663273b31c9072411.patch";
-      hash = "sha256-fUss4kqlFiXRr37AIaeWEv/4Bpzx5xkW28OEnsjQqzY=";
-    })
-  ];
-
-  build-system = with python3.pkgs; [
-    flit-core
-  ];
-
-  nativeBuildInputs = [
-    gobject-introspection
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    pango
-  ]
-  ++ lib.optional notifySupport libnotify
-  ++ lib.optional networkSupport networkmanager;
-
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      bleach
-      bottle
-      dataclasses-json
-      deepdiff
-      levenshtein
-      mpv
-      peewee
-      pychromecast
-      pygobject3
-      python-dateutil
-      requests
-      semver
-      thefuzz
-    ]
-    ++ lib.optional keyringSupport keyring;
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # https://github.com/sublime-music/sublime-music/issues/439
-    "test_get_music_directory"
-  ];
-
-  pythonImportsCheck = [
-    "sublime_music"
-  ];
-
-  postInstall = ''
-    install -Dm444 sublime-music.desktop      -t $out/share/applications
-    install -Dm444 sublime-music.metainfo.xml -t $out/share/metainfo
-
-    for size in 16 22 32 48 64 72 96 128 192 512 1024; do
-        install -Dm444 logo/rendered/"$size".png \
-          $out/share/icons/hicolor/"$size"x"$size"/apps/sublime-music.png
-    done
-  '';
-
-  meta = {
-    description = "GTK3 Subsonic/Airsonic client";
-    homepage = "https://sublimemusic.app";
-    changelog = "https://github.com/sublime-music/sublime-music/blob/v${version}/CHANGELOG.rst";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      albakham
-      sumnerevans
-    ];
-    mainProgram = "sublime-music";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 043041e28f8f..35e2a7515865 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2371,6 +2371,7 @@ mapAliases {
   strawberry-qt6 = throw "strawberry-qt6 has been replaced by strawberry"; # Added 2025-07-19
   strelka = throw "strelka depends on Python 2.6+, and does not support Python 3."; # Added 2025-03-17
   subberthehut = throw "'subberthehut' has been removed as it was unmaintained upstream"; # Added 2025-05-17
+  sublime-music = throw "`sublime-music` has been removed because upstream has announced it is no longer maintained. Upstream suggests using `supersonic` instead."; # Added 2025-09-20
   substituteAll = throw "`substituteAll` has been removed. Use `replaceVars` instead."; # Added 2025-05-23
   substituteAllFiles = throw "`substituteAllFiles` has been removed. Use `replaceVars` for each file instead."; # Added 2025-05-23
   suidChroot = throw "'suidChroot' has been dropped as it was unmaintained, failed to build and had questionable security considerations"; # Added 2025-05-17
