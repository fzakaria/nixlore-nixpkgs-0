From: "Eduard Bachmakov" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: remove libgpod depedency/feature
Date: Fri, 18 Jul 2025 14:35:54 +0000
Message-ID: <426403.patch.e5b653435f65@nixpkgs.nixlore.dev>
In-Reply-To: <426403@nixpkgs.nixlore.dev>
References: <426403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426403/commits/e5b653435f65cfbdc4b632922104abe43c9e654a
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by the gettext breakage ... but a library this old, abandoned, and only relevant for hardware many years out of sale/warranty is unlikely to be needed by many (any?).
---
 pkgs/applications/audio/strawberry/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 9fd22a49e86a..e1c70ed591ff 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -13,7 +13,6 @@
   libXdmcp,
   libcdio,
   libebur128,
-  libgpod,
   libidn2,
   libmtp,
   libpthreadstubs,
@@ -36,10 +35,6 @@
   rapidjson,
 }:
 
-let
-  inherit (lib) optionals;
-
-in
 stdenv.mkDerivation rec {
   pname = "strawberry";
   version = "1.2.11";
@@ -78,8 +73,7 @@ stdenv.mkDerivation rec {
       sparsehash
       rapidjson
     ]
-    ++ optionals stdenv.hostPlatform.isLinux [
-      libgpod
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       libpulseaudio
       libselinux
       libsepol
@@ -103,10 +97,12 @@ stdenv.mkDerivation rec {
       qttools
       wrapQtAppsHook
     ]
-    ++ optionals stdenv.hostPlatform.isLinux [
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       util-linux
     ];
 
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_GPOD" false) ];
+
   postInstall = ''
     qtWrapperArgs+=(
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
