From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] icemon: 3.3 -> 3.3-unstable-2025-05-15
Date: Thu, 25 Dec 2025 00:28:24 +0000
Message-ID: <473966.patch.1d4ae34d53ed@nixpkgs.nixlore.dev>
In-Reply-To: <473966@nixpkgs.nixlore.dev>
References: <473966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473966/commits/1d4ae34d53ed87ad28003f69e2cbaf7b51f72880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Diff:
https://github.com/icecc/icemon/compare/v3.3...d0969453c7d4467e22dcff0f218b31e81136afbe

- Fixes build with CMake 4.

- Migrates from Qt5 to Qt6.

- Latest upstream commit is not tracked as the application seg faults.

(cherry picked from commit 7c460ea75b727efb3e87df454f5dfa7c88eaefaa)
---
 pkgs/by-name/ic/icemon/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ic/icemon/package.nix b/pkgs/by-name/ic/icemon/package.nix
index 89519241d280..863ffd5125c1 100644
--- a/pkgs/by-name/ic/icemon/package.nix
+++ b/pkgs/by-name/ic/icemon/package.nix
@@ -6,31 +6,31 @@
   extra-cmake-modules,
   icecream,
   libcap_ng,
-  libsForQt5,
   lzo,
+  qt6,
   zstd,
   libarchive,
 }:
 
 stdenv.mkDerivation rec {
   pname = "icemon";
-  version = "3.3";
+  version = "3.3-unstable-2025-05-15";
 
   src = fetchFromGitHub {
     owner = "icecc";
     repo = "icemon";
-    rev = "v${version}";
-    sha256 = "09jnipr67dhawbxfn69yh7mmjrkylgiqmd0gmc2limd3z15d7pgc";
+    rev = "d0969453c7d4467e22dcff0f218b31e81136afbe";
+    hash = "sha256-jN374J8PytnZgVEUSZ6DakmPmi411ABJffzuZ5CodJ8=";
   };
 
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
     icecream
-    libsForQt5.qtbase
+    qt6.qtbase
     libcap_ng
     lzo
     zstd
