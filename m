From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] putty: move arguments out of top-level
Date: Wed, 08 Jul 2026 20:36:39 +0000
Message-ID: <539712.patch.a06c213ca965@nixpkgs.nixlore.dev>
In-Reply-To: <539712@nixpkgs.nixlore.dev>
References: <539712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539712/commits/a06c213ca965848e499181c96e744cf36ca941a2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/putty/default.nix | 7 ++++++-
 pkgs/top-level/all-packages.nix                       | 4 +---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/putty/default.nix b/pkgs/applications/networking/remote/putty/default.nix
index cf810c6e8af4..660601973248 100644
--- a/pkgs/applications/networking/remote/putty/default.nix
+++ b/pkgs/applications/networking/remote/putty/default.nix
@@ -6,11 +6,16 @@
   perl,
   pkg-config,
   gtk3,
+  gtk3-x11,
   ncurses,
   copyDesktopItems,
   makeDesktopItem,
 }:
 
+let
+  gtk3' = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
+in
+
 stdenv.mkDerivation rec {
   version = "0.84";
   pname = "putty";
@@ -30,7 +35,7 @@ stdenv.mkDerivation rec {
     copyDesktopItems
   ];
   buildInputs = lib.optionals stdenv.hostPlatform.isUnix [
-    gtk3
+    gtk3'
     ncurses
   ];
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f60ea1c7b9ff..8116cf0c11d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10927,9 +10927,7 @@ with pkgs;
 
   pwntools = with python3Packages; toPythonApplication pwntools;
 
-  putty = callPackage ../applications/networking/remote/putty {
-    gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
-  };
+  putty = callPackage ../applications/networking/remote/putty { };
 
   qmasterpassword-wayland = qmasterpassword.override {
     x11Support = false;
