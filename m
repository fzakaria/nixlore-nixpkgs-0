From: "outfoxxed" <outfoxxed@outfoxxed.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: avoid caching qml from store path symlinks
Date: Sat, 18 Jul 2026 06:26:44 +0000
Message-ID: <543135.patch.b80cc82f3755@nixpkgs.nixlore.dev>
In-Reply-To: <543135@nixpkgs.nixlore.dev>
References: <543135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543135/commits/b80cc82f3755f834caca1da6bd0b02c4b6c4d93c
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtdeclarative/dont-cache-nix-store-paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/dont-cache-nix-store-paths.patch b/pkgs/development/libraries/qt-6/modules/qtdeclarative/dont-cache-nix-store-paths.patch
index ef5d108db10c..cf363bdec4dd 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/dont-cache-nix-store-paths.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/dont-cache-nix-store-paths.patch
@@ -4,7 +4,7 @@
          return false;
      }
  
-+    if (unitUrl.path().startsWith(QStringLiteral("@nixStore@"))) {
++    if (QFileInfo(unitUrl.path()).canonicalFilePath().startsWith(QStringLiteral("@nixStore@"))) {
 +        // We don't store bytecode for bare QML files in the nix store as the
 +        // paths will change every time the application updates, filling caches
 +        // endlessly with junk.
