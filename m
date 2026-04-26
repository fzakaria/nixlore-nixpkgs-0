From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/44] ksmoothdock: drop
Date: Sun, 26 Apr 2026 12:56:49 +0000
Message-ID: <513691.patch.937c2412f2fe@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/937c2412f2fe99863b3fcc72a7fca76a11225440
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/ksmoothdock/default.nix | 49 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/misc/ksmoothdock/default.nix

diff --git a/pkgs/applications/misc/ksmoothdock/default.nix b/pkgs/applications/misc/ksmoothdock/default.nix
deleted file mode 100644
index 853904523636..000000000000
--- a/pkgs/applications/misc/ksmoothdock/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  kactivities,
-  qtbase,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "KSmoothDock";
-  version = "6.3";
-
-  src = fetchFromGitHub {
-    owner = "dangvd";
-    repo = "ksmoothdock";
-    rev = "v${version}";
-    sha256 = "sha256-hO7xgjFMFrEhQs3oc2peFTjSVEDsl7Ma/TeVybEZMEk=";
-  };
-
-  # Upstream seems dead and there are new deprecation warnings in KF5.100
-  # Remember, kids: friends don't let friends build with -Werror
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt --replace "-Werror" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kactivities
-    qtbase
-  ];
-
-  cmakeDir = "../src";
-
-  meta = {
-    description = "Cool desktop panel for KDE Plasma 5";
-    mainProgram = "ksmoothdock";
-    license = lib.licenses.mit;
-    homepage = "https://dangvd.github.io/ksmoothdock/";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 16f10e475d4e..f18fb7aca085 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1040,6 +1040,7 @@ mapAliases {
   krb5Full = throw "'krb5Full' has been renamed to/replaced by 'krb5'"; # Converted to throw 2025-10-27
   krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
+  ksmoothdock = throw "'ksmoothdock' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01
   kube3d = throw "'kube3d' has been renamed to/replaced by 'k3d'"; # Converted to throw 2025-10-27
   kubei = throw "'kubei' has been renamed to/replaced by 'kubeclarity'"; # Converted to throw 2025-10-27
   kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96bb87875af1..e659ff15c90c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2635,7 +2635,6 @@ with pkgs;
 
   kwalletcli = libsForQt5.callPackage ../tools/security/kwalletcli { };
 
-  ksmoothdock = libsForQt5.callPackage ../applications/misc/ksmoothdock { };
 
   limine-full = limine.override { enableAll = true; };
 
