From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chatty: disable libpurple support
Date: Sat, 24 Oct 2026 12:53:54 +0000
Message-ID: <578315.patch.9ea5024856f5@nixpkgs.nixlore.dev>
In-Reply-To: <578315@nixpkgs.nixlore.dev>
References: <578315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578315/commits/9ea5024856f5c791b2d9d7fc11e5254ed8656b0f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disabled upstream by default after release: https://gitlab.gnome.org/World/Chatty/-/commit/c0955b7c9d3e129a555ecadbf54559a2973ccee2
---
 pkgs/by-name/ch/chatty/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chatty/package.nix b/pkgs/by-name/ch/chatty/package.nix
index dcc9275913ae..44501db47199 100644
--- a/pkgs/by-name/ch/chatty/package.nix
+++ b/pkgs/by-name/ch/chatty/package.nix
@@ -22,10 +22,8 @@
   libadwaita,
   libphonenumber,
   modemmanager,
-  pidgin,
   protobuf,
   sqlite,
-  plugins ? [ ],
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -64,17 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libphonenumber
     modemmanager
-    pidgin
     protobuf
     sqlite
   ];
 
-  preFixup = lib.optionalString (plugins != [ ]) ''
-    gappsWrapperArgs+=(
-      --prefix PURPLE_PLUGIN_PATH : ${lib.escapeShellArg (pidgin.makePluginPath plugins)}
-      ${lib.concatMapStringsSep " " (p: p.wrapArgs or "") plugins}
-    )
-  '';
+  mesonFlags = [
+    (lib.mesonEnable "purple" false)
+  ];
 
   meta = {
     description = "XMPP and SMS messaging via libpurple and ModemManager";
