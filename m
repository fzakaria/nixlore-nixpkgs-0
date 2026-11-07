From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] lemmy: add lucasew and NGI team as maintainers
Date: Sat, 07 Nov 2026 17:48:36 +0000
Message-ID: <584605.patch.9070933ee15d@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/9070933ee15d4fefcaf0599b69810096c4901ef5
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Build (xAI Grok 4.6)
(cherry picked from commit b51748b64af15d7604260a7da3935fc050b74050)
---
 nixos/modules/services/web-apps/lemmy.nix | 6 +++++-
 nixos/tests/lemmy.nix                     | 8 ++++++--
 pkgs/servers/web-apps/lemmy/server.nix    | 2 ++
 pkgs/servers/web-apps/lemmy/ui.nix        | 2 ++
 4 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 54194518ca3b..3eed7f1c431b 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -11,7 +11,11 @@ let
   settingsFormat = pkgs.formats.json { };
 in
 {
-  meta.maintainers = with maintainers; [ happysalada ];
+  meta.maintainers = with maintainers; [
+    happysalada
+    lucasew
+  ];
+  meta.teams = [ teams.ngi ];
   meta.doc = ./lemmy.md;
 
   imports = [
diff --git a/nixos/tests/lemmy.nix b/nixos/tests/lemmy.nix
index 31eef526f29c..475aee3e2890 100644
--- a/nixos/tests/lemmy.nix
+++ b/nixos/tests/lemmy.nix
@@ -6,8 +6,12 @@ let
 in
 {
   name = "lemmy";
-  meta = with lib.maintainers; {
-    maintainers = [ mightyiam ];
+  meta = {
+    maintainers = with lib.maintainers; [
+      mightyiam
+      lucasew
+    ];
+    teams = [ lib.teams.ngi ];
   };
 
   nodes = {
diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index 1b6028b4f37e..5a6a0b71f916 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -84,7 +84,9 @@ rustPlatform.buildRustPackage rec {
       happysalada
       billewanick
       georgyo
+      lucasew
     ];
+    teams = [ lib.teams.ngi ];
     mainProgram = "lemmy_server";
   };
 }
diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index b44e20f314b4..d4defcff2447 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -90,7 +90,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       happysalada
       billewanick
       georgyo
+      lucasew
     ];
+    teams = [ lib.teams.ngi ];
     inherit (nodejs.meta) platforms;
   };
 })
