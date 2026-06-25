From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yquake2{,-ctf,-ground-zero,-the-reckoning,-all-games}: migrate to by-name
Date: Thu, 25 Jun 2026 22:45:06 +0000
Message-ID: <535417.patch.a4d9d272f99f@nixpkgs.nixlore.dev>
In-Reply-To: <535417@nixpkgs.nixlore.dev>
References: <535417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535417/commits/a4d9d272f99fee4782612d1dbfe92b7c684599c9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/yq/yquake2-all-games/package.nix | 132 ++++++++++++++++++
 pkgs/by-name/yq/yquake2-ctf/package.nix       | 107 ++++++++++++++
 .../yq/yquake2-ground-zero/package.nix        | 107 ++++++++++++++
 .../yq/yquake2-the-reckoning/package.nix      | 107 ++++++++++++++
 pkgs/by-name/yq/yquake2/package.nix           |  85 +++++++++++
 pkgs/games/quake2/yquake2/default.nix         | 131 -----------------
 pkgs/games/quake2/yquake2/games.nix           |  74 ----------
 pkgs/games/quake2/yquake2/wrapper.nix         |  68 ---------
 pkgs/top-level/all-packages.nix               |  10 --
 9 files changed, 538 insertions(+), 283 deletions(-)
 create mode 100644 pkgs/by-name/yq/yquake2-all-games/package.nix
 create mode 100644 pkgs/by-name/yq/yquake2-ctf/package.nix
 create mode 100644 pkgs/by-name/yq/yquake2-ground-zero/package.nix
 create mode 100644 pkgs/by-name/yq/yquake2-the-reckoning/package.nix
 create mode 100644 pkgs/by-name/yq/yquake2/package.nix
 delete mode 100644 pkgs/games/quake2/yquake2/default.nix
 delete mode 100644 pkgs/games/quake2/yquake2/games.nix
 delete mode 100644 pkgs/games/quake2/yquake2/wrapper.nix

diff --git a/pkgs/by-name/yq/yquake2-all-games/package.nix b/pkgs/by-name/yq/yquake2-all-games/package.nix
new file mode 100644
index 000000000000..1af4624e773c
--- /dev/null
+++ b/pkgs/by-name/yq/yquake2-all-games/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildEnv,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  yquake2,
+}:
+
+let
+  games = [
+    {
+      id = "ctf";
+      title = "ctf";
+      version = "1.07";
+      description = "'Capture The Flag' for Yamagi Quake II";
+      sha256 = "0i9bwhjvq6yhalrsbzjambh27fdzrzgswqz3jgfn9qw6k1kjvlin";
+    }
+    {
+      id = "rogue";
+      title = "ground-zero";
+      version = "2.07";
+      description = "'Ground Zero' for Yamagi Quake II";
+      sha256 = "1m2r4vgfdxpsi0lkf32liwf1433mdhhmjxiicjwzqjlkncjyfcb1";
+    }
+    {
+      id = "xatrix";
+      title = "the-reckoning";
+      version = "2.08";
+      description = "'The Reckoning' for Yamagi Quake II";
+      sha256 = "1wp9fg1q8nly2r9hh4394r1h4dxyni3lvdy7g419cz5s8hhn5msr";
+    }
+  ];
+
+  gameDrvs = map (
+    game:
+    stdenv.mkDerivation rec {
+      inherit (game)
+        id
+        version
+        description
+        title
+        sha256
+        ;
+      pname = "yquake2-${title}";
+
+      src = fetchFromGitHub {
+        inherit sha256;
+        owner = "yquake2";
+        repo = id;
+        rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+      };
+
+      env =
+        # Uses `false` and `true` as enum constants, which are keywords in C23 (GCC 15 default)
+        lib.optionalAttrs stdenv.cc.isGNU {
+          NIX_CFLAGS_COMPILE = "-std=gnu17";
+        };
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/lib/yquake2/${id}
+        cp release/* $out/lib/yquake2/${id}
+        runHook postInstall
+      '';
+
+      meta = {
+        inherit description;
+        homepage = "https://www.yamagi.org/quake2/";
+        license = lib.licenses.unfree;
+        platforms = lib.platforms.unix;
+        maintainers = with lib.maintainers; [ tadfisher ];
+      };
+    }
+  ) games;
+
+  env = buildEnv {
+    name = "yquake2-all-games-env";
+    paths = [
+      yquake2
+    ]
+    ++ gameDrvs;
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "yquake2-all-games";
+  version = lib.getVersion yquake2;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+  ''
+  + lib.concatMapStringsSep "\n" (game: ''
+    makeWrapper ${env}/bin/yquake2 $out/bin/yquake2-${game.title} \
+      --add-flags "+set game ${game.id}"
+    makeWrapper ${env}/bin/yq2ded $out/bin/yq2ded-${game.title} \
+      --add-flags "+set game ${game.id}"
+  '') games
+  + ''
+    install -Dm644 ${yquake2}/share/icons/hicolor/512x512/apps/yamagi-quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
+    runHook postInstall
+  '';
+
+  desktopItems = map (
+    game:
+    makeDesktopItem {
+      name = game.id;
+      exec = game.title;
+      icon = "yamagi-quake2";
+      desktopName = game.id;
+      comment = game.description;
+      categories = [
+        "Game"
+        "Shooter"
+      ];
+    }
+  ) games;
+
+  meta = {
+    description = "Yamagi Quake II with all add-on games";
+  };
+}
diff --git a/pkgs/by-name/yq/yquake2-ctf/package.nix b/pkgs/by-name/yq/yquake2-ctf/package.nix
new file mode 100644
index 000000000000..363a40559305
--- /dev/null
+++ b/pkgs/by-name/yq/yquake2-ctf/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildEnv,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  yquake2,
+}:
+
+let
+  game = {
+    id = "ctf";
+    title = "ctf";
+    version = "1.07";
+    description = "'Capture The Flag' for Yamagi Quake II";
+    sha256 = "0i9bwhjvq6yhalrsbzjambh27fdzrzgswqz3jgfn9qw6k1kjvlin";
+  };
+
+  gameDrv = stdenv.mkDerivation rec {
+    inherit (game)
+      id
+      version
+      description
+      title
+      ;
+    pname = "yquake2-${title}";
+
+    src = fetchFromGitHub {
+      inherit (game) sha256;
+      owner = "yquake2";
+      repo = id;
+      rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+    };
+
+    env =
+      # Uses `false` and `true` as enum constants, which are keywords in C23 (GCC 15 default)
+      lib.optionalAttrs stdenv.cc.isGNU {
+        NIX_CFLAGS_COMPILE = "-std=gnu17";
+      };
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/lib/yquake2/${id}
+      cp release/* $out/lib/yquake2/${id}
+      runHook postInstall
+    '';
+
+    meta = {
+      inherit description;
+      homepage = "https://www.yamagi.org/quake2/";
+      license = lib.licenses.unfree;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ tadfisher ];
+    };
+  };
+
+  env = buildEnv {
+    name = "yquake2-ctf-env";
+    paths = [
+      yquake2
+      gameDrv
+    ];
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "yquake2-ctf";
+  version = lib.getVersion yquake2;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    makeWrapper ${env}/bin/yquake2 $out/bin/yquake2-${game.title} \
+      --add-flags "+set game ${game.id}"
+    makeWrapper ${env}/bin/yq2ded $out/bin/yq2ded-${game.title} \
+      --add-flags "+set game ${game.id}"
+    install -Dm644 ${yquake2}/share/icons/hicolor/512x512/apps/yamagi-quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = game.id;
+      exec = game.title;
+      icon = "yamagi-quake2";
+      desktopName = game.id;
+      comment = game.description;
+      categories = [
+        "Game"
+        "Shooter"
+      ];
+    })
+  ];
+
+  meta = {
+    inherit (game) description;
+  };
+}
diff --git a/pkgs/by-name/yq/yquake2-ground-zero/package.nix b/pkgs/by-name/yq/yquake2-ground-zero/package.nix
new file mode 100644
index 000000000000..60a24836b540
--- /dev/null
+++ b/pkgs/by-name/yq/yquake2-ground-zero/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildEnv,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  yquake2,
+}:
+
+let
+  game = {
+    id = "rogue";
+    title = "ground-zero";
+    version = "2.07";
+    description = "'Ground Zero' for Yamagi Quake II";
+    sha256 = "1m2r4vgfdxpsi0lkf32liwf1433mdhhmjxiicjwzqjlkncjyfcb1";
+  };
+
+  gameDrv = stdenv.mkDerivation rec {
+    inherit (game)
+      id
+      version
+      description
+      title
+      ;
+    pname = "yquake2-${title}";
+
+    src = fetchFromGitHub {
+      inherit (game) sha256;
+      owner = "yquake2";
+      repo = id;
+      rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+    };
+
+    env =
+      # Uses `false` and `true` as enum constants, which are keywords in C23 (GCC 15 default)
+      lib.optionalAttrs stdenv.cc.isGNU {
+        NIX_CFLAGS_COMPILE = "-std=gnu17";
+      };
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/lib/yquake2/${id}
+      cp release/* $out/lib/yquake2/${id}
+      runHook postInstall
+    '';
+
+    meta = {
+      inherit description;
+      homepage = "https://www.yamagi.org/quake2/";
+      license = lib.licenses.unfree;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ tadfisher ];
+    };
+  };
+
+  env = buildEnv {
+    name = "yquake2-ground-zero-env";
+    paths = [
+      yquake2
+      gameDrv
+    ];
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "yquake2-ground-zero";
+  version = lib.getVersion yquake2;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    makeWrapper ${env}/bin/yquake2 $out/bin/yquake2-${game.title} \
+      --add-flags "+set game ${game.id}"
+    makeWrapper ${env}/bin/yq2ded $out/bin/yq2ded-${game.title} \
+      --add-flags "+set game ${game.id}"
+    install -Dm644 ${yquake2}/share/icons/hicolor/512x512/apps/yamagi-quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = game.id;
+      exec = game.title;
+      icon = "yamagi-quake2";
+      desktopName = game.id;
+      comment = game.description;
+      categories = [
+        "Game"
+        "Shooter"
+      ];
+    })
+  ];
+
+  meta = {
+    inherit (game) description;
+  };
+}
diff --git a/pkgs/by-name/yq/yquake2-the-reckoning/package.nix b/pkgs/by-name/yq/yquake2-the-reckoning/package.nix
new file mode 100644
index 000000000000..14f849be4851
--- /dev/null
+++ b/pkgs/by-name/yq/yquake2-the-reckoning/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildEnv,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  yquake2,
+}:
+
+let
+  game = {
+    id = "xatrix";
+    title = "the-reckoning";
+    version = "2.08";
+    description = "'The Reckoning' for Yamagi Quake II";
+    sha256 = "1wp9fg1q8nly2r9hh4394r1h4dxyni3lvdy7g419cz5s8hhn5msr";
+  };
+
+  gameDrv = stdenv.mkDerivation rec {
+    inherit (game)
+      id
+      version
+      description
+      title
+      ;
+    pname = "yquake2-${title}";
+
+    src = fetchFromGitHub {
+      inherit (game) sha256;
+      owner = "yquake2";
+      repo = id;
+      rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+    };
+
+    env =
+      # Uses `false` and `true` as enum constants, which are keywords in C23 (GCC 15 default)
+      lib.optionalAttrs stdenv.cc.isGNU {
+        NIX_CFLAGS_COMPILE = "-std=gnu17";
+      };
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/lib/yquake2/${id}
+      cp release/* $out/lib/yquake2/${id}
+      runHook postInstall
+    '';
+
+    meta = {
+      inherit description;
+      homepage = "https://www.yamagi.org/quake2/";
+      license = lib.licenses.unfree;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ tadfisher ];
+    };
+  };
+
+  env = buildEnv {
+    name = "yquake2-the-reckoning-env";
+    paths = [
+      yquake2
+      gameDrv
+    ];
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "yquake2-the-reckoning";
+  version = lib.getVersion yquake2;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    makeWrapper ${env}/bin/yquake2 $out/bin/yquake2-${game.title} \
+      --add-flags "+set game ${game.id}"
+    makeWrapper ${env}/bin/yq2ded $out/bin/yq2ded-${game.title} \
+      --add-flags "+set game ${game.id}"
+    install -Dm644 ${yquake2}/share/icons/hicolor/512x512/apps/yamagi-quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = game.id;
+      exec = game.title;
+      icon = "yamagi-quake2";
+      desktopName = game.id;
+      comment = game.description;
+      categories = [
+        "Game"
+        "Shooter"
+      ];
+    })
+  ];
+
+  meta = {
+    inherit (game) description;
+  };
+}
diff --git a/pkgs/by-name/yq/yquake2/package.nix b/pkgs/by-name/yq/yquake2/package.nix
new file mode 100644
index 000000000000..8600d5e9ee98
--- /dev/null
+++ b/pkgs/by-name/yq/yquake2/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  SDL2,
+  libGL,
+  curl,
+  openalSupport ? true,
+  openal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yquake2";
+  version = "8.60";
+
+  src = fetchFromGitHub {
+    owner = "yquake2";
+    repo = "yquake2";
+    rev = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-XD0Fnx3TZwZUvjLOpzM5oWoIQFykDuBOddQXudkiyB0=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/client/curl/qcurl.c \
+      --replace "\"libcurl.so.3\", \"libcurl.so.4\"" "\"${curl.out}/lib/libcurl.so\", \"libcurl.so.3\", \"libcurl.so.4\""
+  ''
+  + lib.optionalString (openalSupport && !stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace Makefile \
+      --replace "\"libopenal.so.1\"" "\"${openal}/lib/libopenal.so.1\""
+  '';
+
+  buildInputs = [
+    SDL2
+    libGL
+    curl
+  ]
+  ++ lib.optional openalSupport openal;
+
+  makeFlags = [
+    "WITH_OPENAL=${lib.boolToYesNo openalSupport}"
+    "WITH_SYSTEMWIDE=yes"
+    "WITH_SYSTEMDIR=\${out}/share/games/quake2"
+  ];
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    # Yamagi Quake II expects all binaries (executables and libs) to be in the
+    # same directory.
+    mkdir -p $out/bin $out/lib/yquake2 $out/share/games/quake2/baseq2
+    cp -r release/* $out/lib/yquake2
+    ln -s $out/lib/yquake2/quake2 $out/bin/yquake2
+    ln -s $out/lib/yquake2/q2ded $out/bin/yq2ded
+    cp $src/stuff/yq2.cfg $out/share/games/quake2/baseq2
+    install -Dm644 stuff/icon/Quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "yquake2";
+      exec = "yquake2";
+      icon = "yamagi-quake2";
+      desktopName = "yquake2";
+      comment = "Yamagi Quake II client";
+      categories = [
+        "Game"
+        "Shooter"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Yamagi Quake II client";
+    homepage = "https://www.yamagi.org/quake2/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ tadfisher ];
+  };
+})
diff --git a/pkgs/games/quake2/yquake2/default.nix b/pkgs/games/quake2/yquake2/default.nix
deleted file mode 100644
index 76654c232d45..000000000000
--- a/pkgs/games/quake2/yquake2/default.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  buildEnv,
-  makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
-  SDL2,
-  libGL,
-  curl,
-  openalSupport ? true,
-  openal,
-}:
-
-let
-  games = import ./games.nix { inherit stdenv lib fetchFromGitHub; };
-
-  wrapper = import ./wrapper.nix {
-    inherit
-      stdenv
-      lib
-      buildEnv
-      makeWrapper
-      yquake2
-      copyDesktopItems
-      makeDesktopItem
-      ;
-  };
-
-  yquake2 = stdenv.mkDerivation rec {
-    pname = "yquake2";
-    version = "8.60";
-
-    src = fetchFromGitHub {
-      owner = "yquake2";
-      repo = "yquake2";
-      rev = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
-      sha256 = "sha256-XD0Fnx3TZwZUvjLOpzM5oWoIQFykDuBOddQXudkiyB0=";
-    };
-
-    postPatch = ''
-      substituteInPlace src/client/curl/qcurl.c \
-        --replace "\"libcurl.so.3\", \"libcurl.so.4\"" "\"${curl.out}/lib/libcurl.so\", \"libcurl.so.3\", \"libcurl.so.4\""
-    ''
-    + lib.optionalString (openalSupport && !stdenv.hostPlatform.isDarwin) ''
-      substituteInPlace Makefile \
-        --replace "\"libopenal.so.1\"" "\"${openal}/lib/libopenal.so.1\""
-    '';
-
-    buildInputs = [
-      SDL2
-      libGL
-      curl
-    ]
-    ++ lib.optional openalSupport openal;
-
-    makeFlags = [
-      "WITH_OPENAL=${lib.boolToYesNo openalSupport}"
-      "WITH_SYSTEMWIDE=yes"
-      "WITH_SYSTEMDIR=\${out}/share/games/quake2"
-    ];
-
-    nativeBuildInputs = [ copyDesktopItems ];
-
-    enableParallelBuilding = true;
-
-    installPhase = ''
-      runHook preInstall
-      # Yamagi Quake II expects all binaries (executables and libs) to be in the
-      # same directory.
-      mkdir -p $out/bin $out/lib/yquake2 $out/share/games/quake2/baseq2
-      cp -r release/* $out/lib/yquake2
-      ln -s $out/lib/yquake2/quake2 $out/bin/yquake2
-      ln -s $out/lib/yquake2/q2ded $out/bin/yq2ded
-      cp $src/stuff/yq2.cfg $out/share/games/quake2/baseq2
-      install -Dm644 stuff/icon/Quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
-      runHook postInstall
-    '';
-
-    desktopItems = [
-      (makeDesktopItem {
-        name = "yquake2";
-        exec = "yquake2";
-        icon = "yamagi-quake2";
-        desktopName = "yquake2";
-        comment = "Yamagi Quake II client";
-        categories = [
-          "Game"
-          "Shooter"
-        ];
-      })
-    ];
-
-    meta = {
-      description = "Yamagi Quake II client";
-      homepage = "https://www.yamagi.org/quake2/";
-      license = lib.licenses.gpl2Plus;
-      platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [ tadfisher ];
-    };
-  };
-
-in
-{
-  inherit yquake2;
-
-  yquake2-ctf = wrapper {
-    games = [ games.ctf ];
-    name = "yquake2-ctf";
-    inherit (games.ctf) description;
-  };
-
-  yquake2-ground-zero = wrapper {
-    games = [ games.ground-zero ];
-    name = "yquake2-ground-zero";
-    inherit (games.ground-zero) description;
-  };
-
-  yquake2-the-reckoning = wrapper {
-    games = [ games.the-reckoning ];
-    name = "yquake2-the-reckoning";
-    inherit (games.the-reckoning) description;
-  };
-
-  yquake2-all-games = wrapper {
-    games = lib.attrValues games;
-    name = "yquake2-all-games";
-    description = "Yamagi Quake II with all add-on games";
-  };
-}
diff --git a/pkgs/games/quake2/yquake2/games.nix b/pkgs/games/quake2/yquake2/games.nix
deleted file mode 100644
index 3d3f11032438..000000000000
--- a/pkgs/games/quake2/yquake2/games.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-}:
-
-let
-  games = {
-    ctf = {
-      id = "ctf";
-      version = "1.07";
-      description = "'Capture The Flag' for Yamagi Quake II";
-      sha256 = "0i9bwhjvq6yhalrsbzjambh27fdzrzgswqz3jgfn9qw6k1kjvlin";
-    };
-
-    ground-zero = {
-      id = "rogue";
-      version = "2.07";
-      description = "'Ground Zero' for Yamagi Quake II";
-      sha256 = "1m2r4vgfdxpsi0lkf32liwf1433mdhhmjxiicjwzqjlkncjyfcb1";
-    };
-
-    the-reckoning = {
-      id = "xatrix";
-      version = "2.08";
-      description = "'The Reckoning' for Yamagi Quake II";
-      sha256 = "1wp9fg1q8nly2r9hh4394r1h4dxyni3lvdy7g419cz5s8hhn5msr";
-    };
-  };
-
-  toDrv =
-    title: data:
-    stdenv.mkDerivation rec {
-      inherit (data)
-        id
-        version
-        description
-        sha256
-        ;
-      inherit title;
-
-      pname = "yquake2-${title}";
-
-      src = fetchFromGitHub {
-        inherit sha256;
-        owner = "yquake2";
-        repo = data.id;
-        rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
-      };
-
-      env =
-        # Uses `false` and `true` as enum constants, which are keywords in C23 (GCC 15 default)
-        lib.optionalAttrs stdenv.cc.isGNU {
-          NIX_CFLAGS_COMPILE = "-std=gnu17";
-        };
-
-      installPhase = ''
-        runHook preInstall
-        mkdir -p $out/lib/yquake2/${id}
-        cp release/* $out/lib/yquake2/${id}
-        runHook postInstall
-      '';
-
-      meta = {
-        inherit (data) description;
-        homepage = "https://www.yamagi.org/quake2/";
-        license = lib.licenses.unfree;
-        platforms = lib.platforms.unix;
-        maintainers = with lib.maintainers; [ tadfisher ];
-      };
-    };
-
-in
-lib.mapAttrs toDrv games
diff --git a/pkgs/games/quake2/yquake2/wrapper.nix b/pkgs/games/quake2/yquake2/wrapper.nix
deleted file mode 100644
index a5bc42fa9d8d..000000000000
--- a/pkgs/games/quake2/yquake2/wrapper.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildEnv,
-  makeWrapper,
-  yquake2,
-  copyDesktopItems,
-  makeDesktopItem,
-}:
-
-{
-  games,
-  name,
-  description,
-}:
-
-let
-  env = buildEnv {
-    name = "${name}-env";
-    paths = [ yquake2 ] ++ games;
-  };
-
-in
-stdenv.mkDerivation {
-  pname = name;
-  version = lib.getVersion yquake2;
-
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-  ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-  ''
-  + lib.concatMapStringsSep "\n" (game: ''
-    makeWrapper ${env}/bin/yquake2 $out/bin/yquake2-${game.title} \
-      --add-flags "+set game ${game.id}"
-    makeWrapper ${env}/bin/yq2ded $out/bin/yq2ded-${game.title} \
-      --add-flags "+set game ${game.id}"
-  '') games
-  + ''
-    install -Dm644 ${yquake2}/share/icons/hicolor/512x512/apps/yamagi-quake2.png $out/share/icons/hicolor/512x512/apps/yamagi-quake2.png;
-    runHook postInstall
-  '';
-
-  desktopItems = map (
-    game:
-    makeDesktopItem {
-      name = game.id;
-      exec = game.title;
-      icon = "yamagi-quake2";
-      desktopName = game.id;
-      comment = game.description;
-      categories = [
-        "Game"
-        "Shooter"
-      ];
-    }
-  ) games;
-
-  meta = {
-    inherit description;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bb26534613f..319042dc440c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10241,16 +10241,6 @@ with pkgs;
   xonotic-glx-unwrapped = xonotic-glx.xonotic-unwrapped;
   xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
 
-  inherit
-    (callPackage ../games/quake2/yquake2 {
-    })
-    yquake2
-    yquake2-ctf
-    yquake2-ground-zero
-    yquake2-the-reckoning
-    yquake2-all-games
-    ;
-
   ### DESKTOP ENVIRONMENTS
 
   arcan-wrapped = arcan.wrapper.override { };
