From: "0x-xnum" <81901593+0x-xnum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtkeychain: fix build by updating cmake flag for Qt6 default
Date: Wed, 15 Jul 2026 15:28:20 +0000
Message-ID: <542271.patch.ff05afeac806@nixpkgs.nixlore.dev>
In-Reply-To: <542271@nixpkgs.nixlore.dev>
References: <542271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542271/commits/ff05afeac806a96d953bb74d2828c4dcf53933a7
X-GitHub-Login: 0x-xnum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtkeychain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
index 37025c587d20..0388ab1bec8f 100644
--- a/pkgs/development/libraries/qtkeychain/default.nix
+++ b/pkgs/development/libraries/qtkeychain/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   cmakeFlags = [
-    "-DBUILD_WITH_QT6=${if lib.versions.major qtbase.version == "6" then "ON" else "OFF"}"
+    "-DBUILD_WITH_QT5=${if lib.versions.major qtbase.version == "5" then "ON" else "OFF"}"
     "-DQT_TRANSLATIONS_DIR=share/qt/translations"
   ];
 
