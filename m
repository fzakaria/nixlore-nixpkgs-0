From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/56] fluxer-users, fluxer-messages: make cargo feature available in check phase
Date: Wed, 14 Oct 2026 17:10:55 +0000
Message-ID: <574069.patch.ed871c290899@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/ed871c2908997914be185bacf841be41a0f3ed28
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/messages.nix | 5 +----
 pkgs/servers/web-apps/fluxer/users.nix    | 5 +----
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/messages.nix b/pkgs/servers/web-apps/fluxer/messages.nix
index 02422e90c7e7..94c0263c3bd1 100644
--- a/pkgs/servers/web-apps/fluxer/messages.nix
+++ b/pkgs/servers/web-apps/fluxer/messages.nix
@@ -17,10 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = fluxerHashes.cargo.hash;
 
-  cargoBuildFlags = [
-    "--features"
-    "scylla"
-  ];
+  buildFeatures = [ "scylla" ];
   buildAndTestSubdir = "fluxer_messages";
   checkType = "debug"; # because of fluxer_svc/src/transport.rs:533:20
 
diff --git a/pkgs/servers/web-apps/fluxer/users.nix b/pkgs/servers/web-apps/fluxer/users.nix
index 9d205e08d5e2..8ef464e5ed24 100644
--- a/pkgs/servers/web-apps/fluxer/users.nix
+++ b/pkgs/servers/web-apps/fluxer/users.nix
@@ -17,10 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = fluxerHashes.cargo.hash;
 
-  cargoBuildFlags = [
-    "--features"
-    "scylla"
-  ];
+  buildFeatures = [ "scylla" ];
   buildAndTestSubdir = "fluxer_users";
 
   nativeCheckInputs = [
