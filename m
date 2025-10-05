From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davmail: use default (not old) zulu and jdk
Date: Sun, 05 Oct 2025 07:22:25 +0000
Message-ID: <448755.patch.4ab512bafb69@nixpkgs.nixlore.dev>
In-Reply-To: <448755@nixpkgs.nixlore.dev>
References: <448755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448755/commits/4ab512bafb69d3fd024d627a96c4a535dbe76a21
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davmail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index 064a1292194c..426b710f7faa 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -7,18 +7,18 @@
   glib,
   gtk2,
   gtk3,
-  jdk11,
+  jdk,
   libXtst,
   coreutils,
   gnugrep,
-  zulu11,
+  zulu,
   preferGtk3 ? true,
   preferZulu ? true,
 }:
 
 let
   rev = 3755;
-  jre' = (if preferZulu then zulu11 else jdk11).override { enableJavaFX = true; };
+  jre' = (if preferZulu then zulu else jdk).override { enableJavaFX = true; };
   gtk' = if preferGtk3 then gtk3 else gtk2;
 in
 stdenv.mkDerivation rec {
