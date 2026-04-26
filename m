From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/44] kaffeine: drop
Date: Sun, 26 Apr 2026 12:56:43 +0000
Message-ID: <513691.patch.ae09e3144ac9@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/ae09e3144ac9502e157d43197e3f7e1c0b2b5552
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kaffeine/default.nix | 53 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/video/kaffeine/default.nix

diff --git a/pkgs/applications/video/kaffeine/default.nix b/pkgs/applications/video/kaffeine/default.nix
deleted file mode 100644
index c730a82499a6..000000000000
--- a/pkgs/applications/video/kaffeine/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  libvlc,
-  libv4l,
-  libx11,
-  kidletime,
-  kdelibs4support,
-  libxscrnsaver,
-  wrapQtAppsHook,
-  qtx11extras,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kaffeine";
-  version = "2.0.19";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    repo = "kaffeine";
-    owner = "Multimedia";
-    rev = "v${version}";
-    hash = "sha256-AHyUS2vyeuWFLRXdIoy1sbssDgzz7N957vyf5rWiooI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libvlc
-    libv4l
-    libx11
-    kidletime
-    qtx11extras
-    kdelibs4support
-    libxscrnsaver
-  ];
-
-  meta = {
-    description = "KDE media player";
-    homepage = "https://apps.kde.org/kaffeine/";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.pasqui23 ];
-    platforms = lib.platforms.all;
-    mainProgram = "kaffeine";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5e94e6eb17cc..e6c18937982d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1006,6 +1006,7 @@ mapAliases {
   k3s_1_31 = throw "'k3s_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
   k3s_1_32 = throw "'k3s_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-03-31
   k4dirstat = throw "'k4dirstat' has been removed due to outdated KF5 dependencies; consider using 'qdirstat' instead."; # Added 2026-05-01
+  kaffeine = throw "'kaffeine' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   kak-lsp = throw "'kak-lsp' has been renamed to/replaced by 'kakoune-lsp'"; # Converted to throw 2025-10-27
   kanidm = throw "'kanidm' alias has been removed. You must use a versioned package, e.g. 'kanidm_1_x'."; # Added 2026-01-29
   kanidm_1_4 = throw "'kanidm_1_4' has been removed as it has reached end of life"; # Added 2025-06-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15731668f354..390738b02649 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2617,8 +2617,6 @@ with pkgs;
   };
   kakouneUtils = callPackage ../applications/editors/kakoune/plugins/kakoune-utils.nix { };
 
-  kaffeine = libsForQt5.callPackage ../applications/video/kaffeine { };
-
   keepkey-agent = with python3Packages; toPythonApplication keepkey-agent;
 
   keybase = callPackage ../tools/security/keybase { };
