From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: fix build against qt 6.12
Date: Wed, 21 Oct 2026 21:21:47 +0000
Message-ID: <577022.patch.b6851342e88e@nixpkgs.nixlore.dev>
In-Reply-To: <577022@nixpkgs.nixlore.dev>
References: <577022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577022/commits/b6851342e88ecc1c7a8aad0c385169adacc8877d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacity/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index eaefd81c7c55..64097cb8b16c 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -60,7 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./macdeployqt-extra-options.patch
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+  postPatch = ''
+    # Unity builds cause a name clash with Qt 6.12's generated QML code.
+    substituteInPlace muse/framework/extensions/qml/Muse/Extensions/CMakeLists.txt \
+      --replace-fail 'ALIAS muse::extensions_qml' 'NO_UNITY ALIAS muse::extensions_qml'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace au3/libraries/au3-files/FileNames.cpp \
       --replace-fail /usr/include/linux/magic.h ${linuxHeaders}/include/linux/magic.h
   '';
