From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: 6.0.5 -> 6.1.0
Date: Thu, 12 Nov 2026 01:33:01 +0000
Message-ID: <586988.patch.8688660c8fd9@nixpkgs.nixlore.dev>
In-Reply-To: <586988@nixpkgs.nixlore.dev>
References: <586988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586988/commits/8688660c8fd9301de03c7997bb0ff7b37331d989
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index b5f01ab3a847..503298741e53 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "6.0.5";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l9/r6GIghNGl1PCSue1nkl9p+CI/6Au1yA36QcQzFe4=";
+    hash = "sha256-pG+n9KBm+AklRSiDG8BKmq5rmAzqWuM+5dLDNeW2Duc=";
   };
 
   passthru = {
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
+  # Provides dbus-run-session for the private-bus regression when checks run.
+  nativeCheckInputs = [ dbus ];
+
   buildInputs = [
     acl
     dbus
