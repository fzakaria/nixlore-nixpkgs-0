From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] qt5.qtbase: fix incorrect use of lib.optional
Date: Sat, 20 Dec 2025 10:00:06 +0000
Message-ID: <472655.patch.eb58c6ec1528@nixpkgs.nixlore.dev>
In-Reply-To: <472655@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655/commits/eb58c6ec15285b7a58159f47fc931bd46513dca8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 835d2a43b7a4..b99cd27dce1a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -517,7 +517,7 @@ stdenv.mkDerivation (
             "-I"
             "${libmysqlclient}/include"
           ]
-          ++ lib.optional (qttranslations != null) [
+          ++ lib.optionals (qttranslations != null) [
             "-translationdir"
             "${qttranslations}/translations"
           ]
