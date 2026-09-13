From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiet: 7.0.1 -> 9.0.2
Date: Sun, 13 Sep 2026 18:31:29 +0000
Message-ID: <562974.patch.e9e44432a557@nixpkgs.nixlore.dev>
In-Reply-To: <562974@nixpkgs.nixlore.dev>
References: <562974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562974/commits/e9e44432a5570ea36e27cc9d6705c660d473033d
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiet/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
index 549a9e0f6472..bb11c8ac0732 100644
--- a/pkgs/by-name/qu/quiet/package.nix
+++ b/pkgs/by-name/qu/quiet/package.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "quiet";
-  version = "7.0.1";
+  version = "9.0.2";
 
   meta = {
     description = "Private, p2p alternative to Slack and Discord built on Tor & IPFS";
@@ -37,9 +37,12 @@ let
   linux = appimageTools.wrapType2 {
     inherit pname version passthru;
 
+    # Quiet invokes pgrep and ps when managing its bundled Tor process. Without them, Tor startup fails with command not found.
+    extraPkgs = pkgs: [ pkgs.procps ];
+
     src = fetchurl {
       url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}.AppImage";
-      hash = "sha256-B1K8/aTs68xs4+1KRzrteFfq7RcrbQubPcM+Mds3hN4=";
+      hash = "sha256-CRQoTc7BbsWeA+6+X5ZjPYHNT4dqd1xZb6b2P83kC90=";
     };
 
     meta = meta // {
@@ -51,8 +54,8 @@ let
     inherit pname version passthru;
 
     src = fetchurl {
-      url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}.dmg";
-      hash = "sha256-QT6t2FSKNxS2c+PbqGlPxGvTpMV+CuNUi/7ccgZ2nAc=";
+      url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}-arm64.dmg";
+      hash = "sha256-G4Hj3YTsVX5Q3x4RnpXI6FPovm9fKXrfaUsZJ5EEUl8=";
     };
 
     nativeBuildInputs = [
