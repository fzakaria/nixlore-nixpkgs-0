From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: fix darwin build
Date: Sat, 14 Nov 2026 14:03:48 +0000
Message-ID: <588185.patch.592f669b6c21@nixpkgs.nixlore.dev>
In-Reply-To: <588185@nixpkgs.nixlore.dev>
References: <588185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588185/commits/592f669b6c21efd9c860bf8909c8a09282faf675
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/az/azahar/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 3be4b79ff34c..8460680e4fd9 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -149,6 +149,14 @@ stdenv.mkDerivation (finalAttrs: {
   + optionalString enableGamemode ''
     substituteInPlace externals/gamemode/include/gamemode_client.h \
       --replace-fail "libgamemode.so.0" "${getLib gamemode}/lib/libgamemode.so.0"
+  ''
+  # With Qt 6.12, include/QtGui/qwindowdefs.h is an unguarded forwarder whose
+  # #include_next resolves to itself, so #import skips the real header
+  + optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/citra_qt/util/metal_util.h \
+      --replace-fail '#import "qwindowdefs.h"' '#include <qwindowdefs.h>'
+    substituteInPlace src/citra_qt/util/metal_util.mm \
+      --replace-fail '#import <qwindowdefs.h>' '#include <qwindowdefs.h>'
   '';
 
   cmakeFlags = [
