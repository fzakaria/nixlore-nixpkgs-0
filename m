From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python-qt: build only hostPlatform darwin arch
Date: Wed, 27 Aug 2025 13:25:26 +0000
Message-ID: <437521.patch.86fa124b5b70@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/86fa124b5b7051e1e8cd274d17f47479c2344411
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/python-qt/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index 6af856a24fcb..a7a6bb961f19 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -24,7 +24,7 @@ let
   versions = "Qt${lib.versions.major qtVersion}-Python${lib.versions.majorMinor pyVersion}";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "python-qt";
+  pname = "python${lib.versions.majorMinor pyVersion}-qt${lib.versions.major qtVersion}";
   version = "3.6.1-unstable-2025-11-20";
 
   src = fetchFromGitHub {
@@ -55,6 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.QTDIR = "${qtbase}"; # Used to find qtcoreversion.h
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/src.pro --replace-fail \
+      "QMAKE_APPLE_DEVICE_ARCHS = x86_64 arm64" \
+      "QMAKE_APPLE_DEVICE_ARCHS = ${stdenv.hostPlatform.darwinArch}"
+  '';
+
   # generated cpp is available for many Qt5 versions but not Qt6
   # ref. https://github.com/MeVisLab/pythonqt#binding-generator
   preConfigure = lib.optionalString qt6Support (
