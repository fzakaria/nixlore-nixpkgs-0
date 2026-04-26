From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/44] pipecontrol: drop
Date: Sun, 26 Apr 2026 12:57:02 +0000
Message-ID: <513691.patch.61feff401d5a@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/61feff401d5a14cc5b73fb58c316851bb4fd1495
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipecontrol/package.nix | 47 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pipecontrol/package.nix

diff --git a/pkgs/by-name/pi/pipecontrol/package.nix b/pkgs/by-name/pi/pipecontrol/package.nix
deleted file mode 100644
index 7dbdf94f9fd3..000000000000
--- a/pkgs/by-name/pi/pipecontrol/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pipewire,
-  cmake,
-  extra-cmake-modules,
-  libsForQt5,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pipecontrol";
-  version = "0.2.12";
-
-  src = fetchFromGitHub {
-    owner = "portaloffreedom";
-    repo = "pipecontrol";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WvQFmoEaxnkI61wPldSnMAoPAxNtI399hdHb/9bkPqc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qttools
-  ];
-
-  buildInputs = [
-    pipewire
-  ]
-  ++ (with libsForQt5; [
-    qtbase
-    kirigami2
-    kcoreaddons
-    ki18n
-    qtquickcontrols2
-  ]);
-
-  meta = {
-    description = "Pipewire control GUI program in Qt (Kirigami2)";
-    mainProgram = "pipecontrol";
-    homepage = "https://github.com/portaloffreedom/pipecontrol";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tilcreator ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5675af9bc26c..498c7ddbc5f9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1677,6 +1677,7 @@ mapAliases {
   pinecone = throw "'pinecone' has been removed, as it is unmaintained and obsolete"; # Added 2026-03-31
   pinentry = throw "'pinentry' has been removed. Pick an appropriate variant like 'pinentry-curses' or 'pinentry-gnome3'"; # Converted to throw 2025-10-26
   pingvin-share = throw "'pingvin-share' has been removed as it was broken and archived upstream"; # Added 2025-11-08
+  pipecontrol = throw "'pipecontrol' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   piper-train = throw "piper-train is now part of the piper package using the `withTrain` override"; # Added 2025-09-03
   plant-it = throw "plant-it backend was discontinued in september 2025"; # Added 2026-01-30
   plant-it-frontend = throw "plant-it-frontend has been presented as being Android-only since the server-side was discontinued in september 2025"; # Added 2026-01-30
