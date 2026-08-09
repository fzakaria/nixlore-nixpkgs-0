From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] ganv: drop
Date: Sun, 09 Aug 2026 15:06:50 +0000
Message-ID: <550819.patch.8c320c06ec6a@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/8c320c06ec6a22c44f253c0aa759f17c87dea8b3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/ga/ganv/package.nix | 51 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/ga/ganv/package.nix

diff --git a/pkgs/by-name/ga/ganv/package.nix b/pkgs/by-name/ga/ganv/package.nix
deleted file mode 100644
index 4c477421a7fd..000000000000
--- a/pkgs/by-name/ga/ganv/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  graphviz,
-  gtk2,
-  gtkmm2,
-  meson,
-  ninja,
-  cmake,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "ganv";
-  version = "1.8.2-unstable-2024-07-04";
-
-  src = fetchFromGitLab {
-    owner = "drobilla";
-    repo = "ganv";
-    rev = "4d2e04dbcabd0b5d715ea7eeeb909f4088055763";
-    hash = "sha256-DzODtYI8uwP65ck8Q90QEnjQbvPobepeQVgNZZjF+jk=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    cmake
-  ];
-
-  buildInputs = [
-    gtk2
-    gtkmm2
-    graphviz
-  ];
-
-  strictDeps = true;
-
-  # libintl detection does not work even if provided
-  mesonAutoFeatures = "disabled";
-
-  meta = {
-    description = "Interactive Gtk canvas widget for graph-based interfaces";
-    mainProgram = "ganv_bench";
-    homepage = "http://drobilla.net";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ t4ccer ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3482652d1d2d..50458414112b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -917,6 +917,7 @@ mapAliases {
   gamecube-tools = throw "gamecube-tools was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   gamehub = throw "'gamehub' has been removed as it was archived upstream and depended on webkitgtk 4.0"; # Added 2026-06-07
   gandi-cli = throw "'gandi-cli' has been removed as it is unmaintained upstream"; # Added 2026-01-11
+  ganv = throw "'ganv' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   garage-webui = throw "'garage-webui' has been removed as it is unmaintained upstream"; # Added 2026-06-23
   garage_0_8 = throw "'garage_0_8' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_8_7 = throw "'garage_0_8_7' has been removed as it is unmaintained upstream"; # Added 2025-06-23
