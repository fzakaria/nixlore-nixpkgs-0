From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphia: drop
Date: Tue, 05 May 2026 11:03:33 +0000
Message-ID: <516816.patch.c0237bf8f2e1@nixpkgs.nixlore.dev>
In-Reply-To: <516816@nixpkgs.nixlore.dev>
References: <516816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516816/commits/c0237bf8f2e17f7826c4a4922c699cf5f490e051
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphia/package.nix | 45 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/gr/graphia/package.nix

diff --git a/pkgs/by-name/gr/graphia/package.nix b/pkgs/by-name/gr/graphia/package.nix
deleted file mode 100644
index dfe38b62a56e..000000000000
--- a/pkgs/by-name/gr/graphia/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  cmake,
-  git,
-  fetchFromGitHub,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "graphia";
-  version = "5.2";
-
-  src = fetchFromGitHub {
-    owner = "graphia-app";
-    repo = "graphia";
-    rev = finalAttrs.version;
-    sha256 = "sha256-tS5oqpwpqvWGu67s8OuA4uQR3Zb5VzHTY/GnfVQki6k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    git # needs to define some hash as a version
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
-    qt6.qtsvg
-    qt6.qtwebengine
-  ];
-
-  meta = {
-    # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/graphia.x86_64-darwin
-    broken =
-      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
-    description = "Visualisation tool for the creation and analysis of graphs";
-    homepage = "https://graphia.app";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "Graphia";
-    maintainers = [ lib.maintainers.bgamari ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a9e30e6bde69..f8d2d296a7fb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -910,6 +910,7 @@ mapAliases {
   gradience = throw "`gradience` has been removed because it was archived upstream."; # Added 2025-09-20
   gradleGen = throw "'gradleGen' has been moved to `gradle-packages.mkGradle`."; # Added 2025-11-02
   grafana_reporter = throw "'grafana_reporter' has been renamed to/replaced by 'grafana-reporter'"; # Converted to throw 2025-10-27
+  graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
