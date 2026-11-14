From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: 6.1.0 -> 6.1.1
Date: Sat, 14 Nov 2026 05:13:07 +0000
Message-ID: <587969.patch.b092e14ce3fe@nixpkgs.nixlore.dev>
In-Reply-To: <587969@nixpkgs.nixlore.dev>
References: <587969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587969/commits/b092e14ce3fe86c5211ffde5098804e8c985e522
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index 503298741e53..994ce9ac8d37 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -18,6 +18,7 @@
   python3,
   qt6,
   udev,
+  xvfb-run,
 }:
 
 let
@@ -31,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "6.1.0";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pG+n9KBm+AklRSiDG8BKmq5rmAzqWuM+5dLDNeW2Duc=";
+    hash = "sha256-bV1KtqE03bOPly8IvT/oSNnBFnIwp3uimmBuwSb6fW0=";
   };
 
   passthru = {
@@ -53,8 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
-  # Provides dbus-run-session for the private-bus regression when checks run.
-  nativeCheckInputs = [ dbus ];
+  nativeCheckInputs = [
+    dbus
+    xvfb-run
+  ];
 
   buildInputs = [
     acl
