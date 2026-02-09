From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/51] qtikz: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:46 +0000
Message-ID: <488870.patch.d5ac65467462@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/d5ac6546746201302247439af000c33d8079cafb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtikz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qt/qtikz/package.nix b/pkgs/by-name/qt/qtikz/package.nix
index 87636d9df9ea..9e06f19576d9 100644
--- a/pkgs/by-name/qt/qtikz/package.nix
+++ b/pkgs/by-name/qt/qtikz/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libsForQt5.qmake
     libsForQt5.wrapQtAppsHook
   ];
-  QT_PLUGIN_PATH = "${libsForQt5.qtbase}/${libsForQt5.qtbase.qtPluginPrefix}";
+  env.QT_PLUGIN_PATH = "${libsForQt5.qtbase}/${libsForQt5.qtbase.qtPluginPrefix}";
 
   buildInputs = [
     libsForQt5.qtbase
