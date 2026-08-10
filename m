From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lemmy: add lucasew and NGI team as maintainers
Date: Mon, 10 Aug 2026 13:05:54 +0000
Message-ID: <551137.patch.b51748b64af1@nixpkgs.nixlore.dev>
In-Reply-To: <551137@nixpkgs.nixlore.dev>
References: <551137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551137/commits/b51748b64af15d7604260a7da3935fc050b74050
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Build (xAI Grok 4.6)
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
