From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend-rs: 1.5.5 -> 1.7.1
Date: Tue, 17 Mar 2026 01:40:35 +0000
Message-ID: <500588.patch.f6e2d59f9964@nixpkgs.nixlore.dev>
In-Reply-To: <500588@nixpkgs.nixlore.dev>
References: <500588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500588/commits/f6e2d59f9964431f05d3db69264c611b366cb39e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
index a6698fd64774..a52b12bf4c6a 100644
--- a/pkgs/by-name/wi/windsend-rs/package.nix
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "windsend-rs";
-  version = "1.5.5";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "doraemonkeys";
     repo = "WindSend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u82VmMuc7+tbc1Qgs5lbyFlNTauJm6E9KFXPHBdTryA=";
+    hash = "sha256-r3D6Uj8buMceqXov6An+OxgOTcNFrX5PwxhphtbeUv0=";
   };
 
-  cargoHash = "sha256-dn6O2cCOPInktrKrcZBwN2FwmKUjm3crCL6yhIPQj/Y=";
+  cargoHash = "sha256-uRL9cnvEZzaO/Qewl8Nm1LZlidCLLDC/RDY2j5byMnE=";
 
   sourceRoot = "${finalAttrs.src.name}/windSend-rs";
 
@@ -44,6 +44,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xdotool
   ];
 
+  checkFlags = [
+    # need x11 server
+    "--skip=route::sync_session::tests::idle_transport_sends_single_heartbeat_probe"
+    "--skip=route::sync_session::tests::out_of_order_event_is_rejected_with_protocol_close"
+    "--skip=route::sync_session::tests::peer_close_releases_session_instead_of_detaching"
+    "--skip=route::sync_session::tests::resume_after_disconnect_replays_detached_queue"
+    "--skip=route::sync_session::tests::slow_partial_inbound_frame_does_not_trip_peer_silence_timeout"
+    "--skip=sync::clipboard_event_hub::tests::remote_applies_update_baseline_without_fan_out"
+    "--skip=sync::clipboard_event_hub::tests::semantic_duplicates_are_not_fanned_out_twice"
+    "--skip=sync::session_registry::tests::detached_session_keeps_fan_out_queue_until_ttl_expires"
+    "--skip=sync::session_registry::tests::resume_attach_rejects_expired_sessions"
+    "--skip=sync::session_registry::tests::resume_attach_rotates_token_bumps_generation_and_applies_resume_ack"
+    "--skip=sync::session_registry::tests::start_attach_rejects_duplicate_session_ids"
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "windsend-rs";
