From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] signal-desktop-bin: use `systemdLibs`
Date: Wed, 03 Sep 2025 11:46:28 +0000
Message-ID: <439824.patch.fa6fb4be98a4@nixpkgs.nixlore.dev>
In-Reply-To: <439824@nixpkgs.nixlore.dev>
References: <439824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439824/commits/fa6fb4be98a43f428c9ee2acb645130f0f051777
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-bin/generic.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 9b0fd4aec65c..4f5e80da95ac 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -45,7 +45,7 @@
   libgbm,
   libwebp,
   # Runtime dependencies:
-  systemd,
+  systemdLibs,
   libnotify,
   libdbusmenu,
   libpulseaudio,
@@ -186,13 +186,13 @@ stdenv.mkDerivation rec {
     nspr
     nss
     pango
-    systemd
+    systemdLibs
     xorg.libxcb
     xorg.libxshmfence
   ];
 
   runtimeDependencies = [
-    (lib.getLib systemd)
+    systemdLibs
     libappindicator-gtk3
     libnotify
     libdbusmenu
