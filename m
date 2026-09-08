From: "Rory&" <root@rory.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tests/draupnir: Fix test script flow to wait for the correct message
Date: Tue, 08 Sep 2026 12:33:34 +0000
Message-ID: <561244.patch.ce920e6b1969@nixpkgs.nixlore.dev>
In-Reply-To: <561244@nixpkgs.nixlore.dev>
References: <561244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561244/commits/ce920e6b1969bf57df6b12770c3318e2fa761d7f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f295799974f990e995a93a10038553bdec008c8)
---
 nixos/tests/matrix/draupnir.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/matrix/draupnir.nix b/nixos/tests/matrix/draupnir.nix
index 18dae8b2fffb..1870483fe116 100644
--- a/nixos/tests/matrix/draupnir.nix
+++ b/nixos/tests/matrix/draupnir.nix
@@ -78,6 +78,7 @@
 
                   async def member_callback(room: MatrixRoom, event: RoomMemberEvent) -> None:
                       if event.membership == "join" and event.sender == "@draupnir:homeserver":
+                          print("Got draupnir join event, sending '!draupnir status'")
                           await client.room_send(
                               room_id=room.room_id,
                               message_type="m.room.message",
@@ -89,7 +90,7 @@
 
                   async def message_callback(room: MatrixRoom, event: RoomMessageNotice) -> None:
                       print(f"{event.sender}: {event.body}")
-                      if event.sender == "@draupnir:homeserver":
+                      if event.sender == "@draupnir:homeserver" and "Repository: " in event.source["content"]["body"] and "Version: " in event.source["content"]["body"]:
                           await client.close()
                           exit(0)
 
@@ -135,9 +136,9 @@
       homeserver.succeed("matrix-synapse-register_new_matrix_user -u moderator -p password --no-admin")
 
       # get draupnir access token
-      payload = json.dumps({ "type": "m.login.password", "user": "draupnir", "password": "password" })
+      draupnir_login_payload = json.dumps({ "type": "m.login.password", "user": "draupnir", "password": "password" })
       homeserver.succeed(
-          f"curl --fail --json '{payload}' http://localhost:8008/_matrix/client/v3/login"
+          f"curl --fail --json '{draupnir_login_payload}' http://localhost:8008/_matrix/client/v3/login"
           + " | jq -r .access_token"
           + " | tee /tmp/draupnir-access-token"
        )
