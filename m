From: "miampf" <miampf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: 2.6.3 -> 2.7.4
Date: Sun, 31 Aug 2025 18:34:59 +0000
Message-ID: <438983.patch.c971cb173232@nixpkgs.nixlore.dev>
In-Reply-To: <438983@nixpkgs.nixlore.dev>
References: <438983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438983/commits/c971cb173232cc670103f70b317d24d764dbe6af
X-GitHub-Login: miampf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novelwriter/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index 96db76a40206..d7bb981a64d8 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -3,11 +3,11 @@
   stdenv,
   python3,
   fetchFromGitHub,
-  qt5,
+  qt6,
   nix-update-script,
 }:
 let
-  version = "2.6.3";
+  version = "2.7.4";
 in
 python3.pkgs.buildPythonApplication {
   pname = "novelwriter";
@@ -18,22 +18,22 @@ python3.pkgs.buildPythonApplication {
     owner = "vkbo";
     repo = "novelWriter";
     rev = "v${version}";
-    hash = "sha256-262YMVqxSZv8G82amdRnHiW/5gnxkYyFSQDiS5gOdBE=";
+    hash = "sha256-um8D5wqAe8KYQBG8XPKKS6iYnHsPLxSHpW710winDkY=";
   };
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
-    pyqt5
+    pyqt6
     pyenchant
-    qt5.qtbase
-    qt5.qtwayland
+    qt6.qtbase
+    qt6.qtwayland
   ];
 
   preBuild = ''
-    export QT_QPA_PLATFORM_PLUGIN_PATH=${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins/platforms
+    export QT_QPA_PLATFORM_PLUGIN_PATH=${qt6.qtbase}/lib/qt-${qt6.qtbase.version}/plugins/platforms
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
