From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/37] psi: drop
Date: Wed, 14 Jan 2026 23:21:42 +0000
Message-ID: <480196.patch.7ed9218538c2@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/7ed9218538c231557b20778c274c3bcb2b04f1c2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/psi/default.nix        | 55 -------------------
 .../psi/fix-cmake-hunspell-1.7.patch          | 12 ----
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/psi/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/psi/fix-cmake-hunspell-1.7.patch

diff --git a/pkgs/applications/networking/instant-messengers/psi/default.nix b/pkgs/applications/networking/instant-messengers/psi/default.nix
deleted file mode 100644
index 3b6d1ddab889..000000000000
--- a/pkgs/applications/networking/instant-messengers/psi/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  wrapQtAppsHook,
-  qtmultimedia,
-  qtx11extras,
-  qttools,
-  qtwebengine,
-  libidn,
-  qca-qt5,
-  libxscrnsaver,
-  hunspell,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "psi";
-  version = "1.5";
-  src = fetchFromGitHub {
-    owner = "psi-im";
-    repo = "psi";
-    rev = version;
-    sha256 = "hXDZODHl14kimRlMQ1XjISQ2kk9NS78axVN3U21wkuM=";
-    fetchSubmodules = true;
-  };
-  patches = [
-    ./fix-cmake-hunspell-1.7.patch
-  ];
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtx11extras
-    qtwebengine
-    libidn
-    qca-qt5
-    libxscrnsaver
-    hunspell
-  ];
-
-  meta = {
-    homepage = "https://psi-im.org";
-    description = "XMPP (Jabber) client";
-    mainProgram = "psi";
-    maintainers = [ lib.maintainers.raskin ];
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/psi/fix-cmake-hunspell-1.7.patch b/pkgs/applications/networking/instant-messengers/psi/fix-cmake-hunspell-1.7.patch
deleted file mode 100644
index 7d5711a6f2bc..000000000000
--- a/pkgs/applications/networking/instant-messengers/psi/fix-cmake-hunspell-1.7.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/cmake/modules/FindHunspell.cmake b/cmake/modules/FindHunspell.cmake
-index a2d180b3..3a5aef3a 100644
---- a/cmake/modules/FindHunspell.cmake
-+++ b/cmake/modules/FindHunspell.cmake
-@@ -64,6 +64,7 @@ set(HUNSPELL_NAMES
- 	hunspell-1.4
- 	hunspell-1.5
- 	hunspell-1.6
-+	hunspell-1.7
- 	libhunspell${d}
- )
- find_library(
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b185767d25cf..677f85857f6c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1701,6 +1701,7 @@ mapAliases {
   protonvpn-gui = warnAlias "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'" proton-vpn; # Added 2026-02-23
   proxmark3-rrg = throw "'proxmark3-rrg' has been renamed to/replaced by 'proxmark3'"; # Converted to throw 2025-10-27
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
+  psi = throw "'psi' has been removed as it depended on EOL qt5 webengine. Consider moving to psi-plus, a somewhat more maintained fork."; # Added 2026-04-15
   pulp = throw "'pulp' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   purescript-psa = throw "'purescript-psa' has been removed because it was unmaintained within nixpkgs"; # Added 2025-12-12
   purple-discord = throw "'purple-discord' has been renamed to/replaced by 'pidginPackages.purple-discord'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c2a3fa8cd27..a2d1743877de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10126,8 +10126,6 @@ with pkgs;
     // (config.profanity or { })
   );
 
-  psi = libsForQt5.callPackage ../applications/networking/instant-messengers/psi { };
-
   pulseview = libsForQt5.callPackage ../applications/science/electronics/pulseview { };
 
   puredata-with-plugins =
