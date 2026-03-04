From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] qt5.qtwebengine: fix use of lib.optional
Date: Wed, 04 Mar 2026 16:43:28 +0000
Message-ID: <496613.patch.6f1c706bb412@nixpkgs.nixlore.dev>
In-Reply-To: <496613@nixpkgs.nixlore.dev>
References: <496613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496613/commits/6f1c706bb412515806dd7c26c1c4e045cd79a63a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 51966dfaea00..72d34f9245db 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -115,7 +115,7 @@ qtModule (
       (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtquickcontrols)
       pkg-config-wrapped-without-prefix
     ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       bootstrap_cmds
       xcbuild
     ];
