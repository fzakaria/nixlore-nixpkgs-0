From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _1password-gui: 8.12.34 -> 8.12.36
Date: Wed, 23 Sep 2026 13:19:29 +0000
Message-ID: <566193.patch.36dbbc3e10f7@nixpkgs.nixlore.dev>
In-Reply-To: <566193@nixpkgs.nixlore.dev>
References: <566193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566193/commits/36dbbc3e10f7eb327d4bff4365d637672090f826
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1Password renamed its desktop entry to
com.onepassword.OnePassword.desktop in 8.12.36. Install whichever entry
the tarball ships so _1password-gui-beta, still on 8.12.32-26.BETA,
keeps building.
---
 pkgs/by-name/_1/_1password-gui/linux.nix    |  4 ++--
 pkgs/by-name/_1/_1password-gui/sources.json | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index 3c1b0ce57696..bd210a83a126 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -109,8 +109,8 @@ stdenv.mkDerivation {
       cp -a * $out/share/1password
 
       # Desktop file
-      install -Dt $out/share/applications resources/1password.desktop
-      substituteInPlace $out/share/applications/1password.desktop \
+      install -Dt $out/share/applications resources/*.desktop
+      substituteInPlace $out/share/applications/*.desktop \
         --replace-fail 'Exec=/opt/1Password/1password' 'Exec=1password'
 
     ''
diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 69d20a61d95d..6c267977201a 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -1,28 +1,28 @@
 {
   "stable": {
     "linux": {
-      "version": "8.12.34",
+      "version": "8.12.36",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.34.x64.tar.gz",
-          "hash": "sha256-KXeEqmZ3C2RWB6fwTJuixK6+1PRtISAkh/UhulcrexM="
+          "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.36.x64.tar.gz",
+          "hash": "sha256-OTyTyAJf7l3adqTQ8eR46YUmzJRuWKIu/ib1QOorVyk="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.34.arm64.tar.gz",
-          "hash": "sha256-6lECNj1s80Qrlqer1nQ9qMHSYfVqYo4aPBg9hPpl/cs="
+          "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.12.36.arm64.tar.gz",
+          "hash": "sha256-S1iFGzv1Knu8eSQ/xrnLqVkcq+i36y0OJxWTutIZKvk="
         }
       }
     },
     "darwin": {
-      "version": "8.12.34",
+      "version": "8.12.36",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.34-x86_64.zip",
-          "hash": "sha256-j3gIIrh39k7m8snzvTh/PmJ6F/ps0LAkLwnyk0SbZSE="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.36-x86_64.zip",
+          "hash": "sha256-HxF+++ireThr4buIFJbwy31LgtUaB+F+4RZvs4zAhQY="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.34-aarch64.zip",
-          "hash": "sha256-Tw15A3rw/wASCmxi/6/lGNO8YUC17PegzvDQW/MroR0="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.36-aarch64.zip",
+          "hash": "sha256-d9Vyc6+96GLIFIYGI/DRFF+4WnP7fjIC4tHMSag3LOQ="
         }
       }
     }
