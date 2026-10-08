From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.jellyfin: fix dependencies
Date: Thu, 08 Oct 2026 14:13:01 +0000
Message-ID: <571740.patch.37194df374ea@nixpkgs.nixlore.dev>
In-Reply-To: <571740@nixpkgs.nixlore.dev>
References: <571740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571740/commits/37194df374ea925a621747b0dd4b6da836a5ee42
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing `typing_extensions`, introduced in <https://github.com/jellyfin/jellyfin-kodi/commit/29e4b210f186e70536c7683473fb113522925699>.

Remove dropped dependencies:

- six: dropped in <https://github.com/jellyfin/jellyfin-kodi/commit/8cabd4e2a3dbd059fe83d59a5adbd3a8915e5487>
- kodi-six: dropped in <https://github.com/jellyfin/jellyfin-kodi/commit/cc0cabf38a683d3bc7802ec9775fe4708ed7bafd>
- signals: dropped in <https://github.com/jellyfin/jellyfin-kodi/commit/34fe28308972dc824d0c08fc4f638ee197c7168b>
---
 pkgs/applications/video/kodi/addons/jellyfin/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/jellyfin/default.nix b/pkgs/applications/video/kodi/addons/jellyfin/default.nix
index b0d06e683c79..d654eed5163e 100644
--- a/pkgs/applications/video/kodi/addons/jellyfin/default.nix
+++ b/pkgs/applications/video/kodi/addons/jellyfin/default.nix
@@ -6,9 +6,7 @@
   kodi,
   requests,
   dateutil,
-  six,
-  kodi-six,
-  signals,
+  typing_extensions,
   websocket,
 }:
 let
@@ -42,10 +40,8 @@ buildKodiAddon rec {
   propagatedBuildInputs = [
     requests
     dateutil
-    six
-    kodi-six
-    signals
     websocket
+    typing_extensions
   ];
 
   meta = {
