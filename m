From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/59] material-kwin-decoration: drop
Date: Sat, 02 Aug 2025 07:02:33 +0000
Message-ID: <430298.patch.9344fa432594@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/9344fa43259410109f1c8fcaf89d99e08bc43108
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 .../ma/material-kwin-decoration/package.nix   | 59 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/ma/material-kwin-decoration/package.nix

diff --git a/pkgs/by-name/ma/material-kwin-decoration/package.nix b/pkgs/by-name/ma/material-kwin-decoration/package.nix
deleted file mode 100644
index 6d005b7a838d..000000000000
--- a/pkgs/by-name/ma/material-kwin-decoration/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libsForQt5,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "material-kwin-decoration";
-  version = "7-unstable-2023-01-15";
-
-  src = fetchFromGitHub {
-    owner = "Zren";
-    repo = "material-decoration";
-    rev = "0e989e5b815b64ee5bca989f983da68fa5556644";
-    hash = "sha256-Ncn5jxkuN4ZBWihfycdQwpJ0j4sRpBGMCl6RNiH4mXg=";
-  };
-
-  # Remove -Werror since it uses deprecated methods
-  postPatch = ''
-    substituteInPlace ./CMakeLists.txt \
-      --replace "add_definitions (-Wall -Werror)" "add_definitions (-Wall)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ (with libsForQt5; [
-    extra-cmake-modules
-    wrapQtAppsHook
-  ]);
-
-  buildInputs = with libsForQt5; [
-    qtx11extras
-    kcoreaddons
-    kguiaddons
-    kdecoration
-    kconfig
-    kconfigwidgets
-    kwindowsystem
-    kiconthemes
-    kwayland
-  ];
-
-  passthru = {
-    updateScript = unstableGitUpdater {
-      tagPrefix = "v";
-    };
-  };
-
-  meta = {
-    description = "Material-ish window decoration theme for KWin";
-    homepage = "https://github.com/Zren/material-decoration";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a17e755f1070..a2b4cb1308a9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1291,6 +1291,7 @@ mapAliases {
   marwaita-ubuntu = lib.warnOnInstantiate "marwaita-ubuntu has been renamed to marwaita-orange" marwaita-orange; # Added 2024-07-08
   marwaita-pop_os = lib.warnOnInstantiate "marwaita-pop_os has been renamed to marwaita-yellow" marwaita-yellow; # Added 2024-10-29
   masari = throw "masari has been removed as it was abandoned upstream"; # Added 2024-07-11
+  material-kwin-decoration = throw "'material-kwin-decoration' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   mathematica9 = throw "mathematica9 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
   mathematica10 = throw "mathematica10 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
   mathematica11 = throw "mathematica11 has been removed as it was obsolete, broken, and depended on OpenCV 2"; # Added 2024-08-20
