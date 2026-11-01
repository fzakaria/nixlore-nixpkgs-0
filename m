From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-panel-colorizer: fix translations
Date: Sun, 01 Nov 2026 15:21:58 +0000
Message-ID: <581802.patch.94b17a45a0b2@nixpkgs.nixlore.dev>
In-Reply-To: <581802@nixpkgs.nixlore.dev>
References: <581802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581802/commits/94b17a45a0b2e753075fc95a0b25084d2200b452
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasma-panel-colorizer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index ec21cce2eb2e..7282e6d0a69c 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   python3,
   glib,
+  gettext,
 }:
 let
   pythonEnv = python3.withPackages (p: [
@@ -31,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     kdePackages.extra-cmake-modules
     makeWrapper
+    gettext
+    python3
   ];
 
   buildInputs = [
@@ -54,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [ ./use-dbus-service-directly.patch ];
 
   postPatch = ''
+    python3 ./kpac i18n --no-merge
+
     substituteInPlace package/contents/ui/tools/service.py \
       --replace-fail '#!/usr/bin/env python' '#!${lib.getExe pythonEnv}'
   '';
