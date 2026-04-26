From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] k4dirstat: drop
Date: Sun, 26 Apr 2026 12:56:42 +0000
Message-ID: <513691.patch.28a644757564@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/28a644757564b4f06c2382c3aff602f8e2a38882
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/k4dirstat/default.nix | 51 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/misc/k4dirstat/default.nix

diff --git a/pkgs/applications/misc/k4dirstat/default.nix b/pkgs/applications/misc/k4dirstat/default.nix
deleted file mode 100644
index 53b4d511b73f..000000000000
--- a/pkgs/applications/misc/k4dirstat/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  kiconthemes,
-  kio,
-  kjobwidgets,
-  kxmlgui,
-  testers,
-  k4dirstat,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "k4dirstat";
-  version = "3.4.3";
-
-  src = fetchFromGitHub {
-    owner = "jeromerobert";
-    repo = "k4dirstat";
-    rev = version;
-    hash = "sha256-TXMUtiPS7qRLm6cCy2ZntYrcNJ0fn6X+3o3P5u7oo08=";
-  };
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kiconthemes
-    kio
-    kjobwidgets
-    kxmlgui
-  ];
-
-  passthru.tests.version = testers.testVersion {
-    package = k4dirstat;
-    command = "k4dirstat -platform offscreen --version &>/dev/stdout";
-  };
-
-  meta = {
-    homepage = "https://github.com/jeromerobert/k4dirstat";
-    description = "Small utility program that sums up disk usage for directory trees";
-    mainProgram = "k4dirstat";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.raboof ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 541d7e57902b..5e94e6eb17cc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1005,6 +1005,7 @@ mapAliases {
   k3s_1_30 = throw "'k3s_1_30' has been removed from nixpkgs as it has reached end of life"; # Added 2025-09-01
   k3s_1_31 = throw "'k3s_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
   k3s_1_32 = throw "'k3s_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-03-31
+  k4dirstat = throw "'k4dirstat' has been removed due to outdated KF5 dependencies; consider using 'qdirstat' instead."; # Added 2026-05-01
   kak-lsp = throw "'kak-lsp' has been renamed to/replaced by 'kakoune-lsp'"; # Converted to throw 2025-10-27
   kanidm = throw "'kanidm' alias has been removed. You must use a versioned package, e.g. 'kanidm_1_x'."; # Added 2026-01-29
   kanidm_1_4 = throw "'kanidm_1_4' has been removed as it has reached end of life"; # Added 2025-06-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e04af46a5ff5..15731668f354 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9659,8 +9659,6 @@ with pkgs;
 
   okteta = libsForQt5.callPackage ../applications/editors/okteta { };
 
-  k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
-
   klayout = libsForQt5.callPackage ../applications/misc/klayout { };
 
   kotatogram-desktop =
