From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/56] fluxer-server: fix licenses
Date: Wed, 14 Oct 2026 17:10:47 +0000
Message-ID: <574069.patch.fb004a09bd42@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/fb004a09bd42437b2075e2cde1b69cbbee09e5be
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/admin.nix       | 2 +-
 pkgs/servers/web-apps/fluxer/api.nix         | 2 +-
 pkgs/servers/web-apps/fluxer/app-proxy.nix   | 7 ++++++-
 pkgs/servers/web-apps/fluxer/gateway.nix     | 2 +-
 pkgs/servers/web-apps/fluxer/gifs.nix        | 2 +-
 pkgs/servers/web-apps/fluxer/media-proxy.nix | 2 +-
 pkgs/servers/web-apps/fluxer/messages.nix    | 2 +-
 pkgs/servers/web-apps/fluxer/push.nix        | 2 +-
 pkgs/servers/web-apps/fluxer/snowflakes.nix  | 2 +-
 pkgs/servers/web-apps/fluxer/static.nix      | 8 +++++++-
 pkgs/servers/web-apps/fluxer/unfurl.nix      | 2 +-
 pkgs/servers/web-apps/fluxer/users.nix       | 2 +-
 12 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/admin.nix b/pkgs/servers/web-apps/fluxer/admin.nix
index 467279539f3a..3c05ca86e096 100644
--- a/pkgs/servers/web-apps/fluxer/admin.nix
+++ b/pkgs/servers/web-apps/fluxer/admin.nix
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Admin console for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer_admin";
diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
index 96bdaf174efb..ae6ddd6b21c0 100644
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "HTTP API and background workers for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-api";
diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index bc1d7dd62eb7..84a734855921 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -139,7 +139,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Web app and edge proxy for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = with lib.licenses; [
+      agpl3Plus # fluxer
+      cc-by-40 # fluxer_app/src/media/images/i-like-food.svg
+      mit # fluxer_app/src/media/images/neko.png, fluxer_app/src/features/accessibility/components/NekoSprite.tsx
+      asl20 # fluxer_app/src/features/ui/components/icons/InboxIcon.tsx
+    ];
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     # Execution note:
diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index 2f8cb9f5617c..f35128e4dcbc 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -121,7 +121,7 @@ beamPackages.rebar3Relx {
 
   meta = {
     description = "Realtime gateway for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     # Execution notes:
diff --git a/pkgs/servers/web-apps/fluxer/gifs.nix b/pkgs/servers/web-apps/fluxer/gifs.nix
index 4eb8eff205e9..d581a585abfe 100644
--- a/pkgs/servers/web-apps/fluxer/gifs.nix
+++ b/pkgs/servers/web-apps/fluxer/gifs.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Gif search and proxy service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-gifs";
diff --git a/pkgs/servers/web-apps/fluxer/media-proxy.nix b/pkgs/servers/web-apps/fluxer/media-proxy.nix
index 3ce0cc76c1f1..168a40d2eb23 100644
--- a/pkgs/servers/web-apps/fluxer/media-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/media-proxy.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "High-throughput media transcoding proxy for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-media-proxy";
diff --git a/pkgs/servers/web-apps/fluxer/messages.nix b/pkgs/servers/web-apps/fluxer/messages.nix
index 8ee3f1b7923e..411337706c18 100644
--- a/pkgs/servers/web-apps/fluxer/messages.nix
+++ b/pkgs/servers/web-apps/fluxer/messages.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Message storage service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-messages";
diff --git a/pkgs/servers/web-apps/fluxer/push.nix b/pkgs/servers/web-apps/fluxer/push.nix
index 9c7ebf8dbe82..90bc03ab0775 100644
--- a/pkgs/servers/web-apps/fluxer/push.nix
+++ b/pkgs/servers/web-apps/fluxer/push.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Push notification delivery service and push relay for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-push";
diff --git a/pkgs/servers/web-apps/fluxer/snowflakes.nix b/pkgs/servers/web-apps/fluxer/snowflakes.nix
index fb5193ac0423..f1c490b77964 100644
--- a/pkgs/servers/web-apps/fluxer/snowflakes.nix
+++ b/pkgs/servers/web-apps/fluxer/snowflakes.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Snowflake ID service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-snowflakes";
diff --git a/pkgs/servers/web-apps/fluxer/static.nix b/pkgs/servers/web-apps/fluxer/static.nix
index 4e38d2cfc688..d3d072ac5263 100644
--- a/pkgs/servers/web-apps/fluxer/static.nix
+++ b/pkgs/servers/web-apps/fluxer/static.nix
@@ -24,7 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Static asset bundle for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license =
+      with lib.licenses;
+      AND [
+        cc-by-sa-40 # fluxer assets
+        cc-by-40 # Twemoji redist
+        # TODO spellcheck licenses - fluxer_static/desktop/spellcheck/dictionaries/NOTICE.md
+      ];
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
   };
diff --git a/pkgs/servers/web-apps/fluxer/unfurl.nix b/pkgs/servers/web-apps/fluxer/unfurl.nix
index f17f8ff1b17b..c1c8ad2305e1 100644
--- a/pkgs/servers/web-apps/fluxer/unfurl.nix
+++ b/pkgs/servers/web-apps/fluxer/unfurl.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Link unfurl and embed service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-unfurl";
diff --git a/pkgs/servers/web-apps/fluxer/users.nix b/pkgs/servers/web-apps/fluxer/users.nix
index c74c4b1a540c..7d6aab0e8bf3 100644
--- a/pkgs/servers/web-apps/fluxer/users.nix
+++ b/pkgs/servers/web-apps/fluxer/users.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "User storage service for Fluxer, a free and open source instant messaging and VoIP chat app";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
     mainProgram = "fluxer-users";
