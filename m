From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otpclient: 4.2.0 -> 5.1.1
Date: Tue, 28 Apr 2026 18:20:03 +0000
Message-ID: <514497.patch.aa0effe587b5@nixpkgs.nixlore.dev>
In-Reply-To: <514497@nixpkgs.nixlore.dev>
References: <514497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514497/commits/aa0effe587b5b3b9b70db3fe9380b521ca5af2c7
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paolostivanin/OTPClient/compare/v4.2.0...v5.1.1
---
 pkgs/by-name/ot/otpclient/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ot/otpclient/package.nix b/pkgs/by-name/ot/otpclient/package.nix
index 914ce9bc7b80..39187ded9172 100644
--- a/pkgs/by-name/ot/otpclient/package.nix
+++ b/pkgs/by-name/ot/otpclient/package.nix
@@ -4,30 +4,32 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  gtk3,
+  gtk4,
   wrapGAppsHook3,
   jansson,
   libgcrypt,
-  libzip,
+  libadwaita,
   libpng,
   libcotp,
-  protobuf,
+  glib,
   protobufc,
   qrencode,
   libsecret,
   libuuid,
   zbar,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "otpclient";
-  version = "4.2.0";
+  version = "5.1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "paolostivanin";
     repo = "otpclient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KGtASCc07NGdjvQ8tIrnQIaEeld9H6z3odytKd8c5aQ=";
+    hash = "sha256-sKXxujzHNQUZj9XloQLsZR12ZhyiY+512FOqgkTrxyQ=";
   };
 
   nativeBuildInputs = [
@@ -37,15 +39,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
+    glib
+    libadwaita
     jansson
     libcotp
     libgcrypt
     libpng
     libsecret
     libuuid
-    libzip
-    protobuf
     protobufc
     qrencode
     zbar
@@ -54,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Highly secure and easy to use OTP client written in C/GTK that supports both TOTP and HOTP";
     homepage = "https://github.com/paolostivanin/OTPClient";
-    changelog = "https://github.com/paolostivanin/OTPClient/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/paolostivanin/OTPClient/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ alexbakker ];
     platforms = lib.platforms.linux;
