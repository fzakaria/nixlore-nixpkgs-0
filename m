From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] krunner-translator: drop
Date: Fri, 22 Aug 2025 08:03:20 +0000
Message-ID: <435812.patch.03279a69c46f@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/03279a69c46f453c633c590c9d53a587ab9b12b9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/krunner-translator/default.nix | 58 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/tools/misc/krunner-translator/default.nix

diff --git a/pkgs/tools/misc/krunner-translator/default.nix b/pkgs/tools/misc/krunner-translator/default.nix
deleted file mode 100644
index ce20c400f5b9..000000000000
--- a/pkgs/tools/misc/krunner-translator/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  krunner,
-  kconfigwidgets,
-  ktextwidgets,
-  kservice,
-  ki18n,
-  translate-shell,
-  qtbase,
-  qtdeclarative,
-  qtlocation,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "krunner-translator";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "naraesk";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "8MusGvNhTxa8Sm8WiSwRaVIfZOeXmgcO4T6H9LqFGLs=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  dontWrapQtApps = true;
-
-  buildInputs = [
-    krunner
-    kconfigwidgets
-    ktextwidgets
-    kservice
-    ki18n
-    qtbase
-    qtdeclarative
-    qtlocation
-  ];
-
-  postPatch = ''
-    substituteInPlace src/translateShellProcess.cpp --replace "start(\"trans\", arguments);" "start(\"${translate-shell}/bin/trans\", arguments);"
-  '';
-
-  meta = with lib; {
-    description = "Plugin for KRunner which integrates a translator, supports Google Translate, Bing Translator, youdao and Baidu Fanyi";
-    homepage = "https://github.com/naraesk/krunner-translator";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ pongo1231 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0287f427a4b5..6d9ed5ed7e3e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1251,6 +1251,7 @@ mapAliases {
   krename = throw "'krename' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   krita-beta = throw "'krita-beta' has been renamed to/replaced by 'krita'"; # Converted to throw 2024-10-17
   krun = throw "'krun' has been renamed to/replaced by 'muvm'"; # Added 2025-05-01
+  krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   kubei = kubeclarity; # Added 2023-05-20
   kubo-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2024-09-24
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c35231b9cec3..7e3f1779c081 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3325,8 +3325,6 @@ with pkgs;
 
   krunner-pass = libsForQt5.callPackage ../tools/security/krunner-pass { };
 
-  krunner-translator = libsForQt5.callPackage ../tools/misc/krunner-translator { };
-
   krunvm = callPackage ../applications/virtualization/krunvm {
     inherit (darwin) sigtool;
   };
