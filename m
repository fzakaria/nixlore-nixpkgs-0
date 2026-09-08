From: "Rory&" <root@rory.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests/draupnir: Include testing list creation, room protection, ACLs and regular policies in tests to extend runtime
Date: Tue, 08 Sep 2026 12:33:35 +0000
Message-ID: <561244.patch.5296977270cb@nixpkgs.nixlore.dev>
In-Reply-To: <561244@nixpkgs.nixlore.dev>
References: <561244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561244/commits/5296977270cbccf91e207a66fe1b54e19e0c07df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f6eed8e7ed24632bb5f781e9eaf646e0f3a5de3)
---
 nixos/tests/matrix/draupnir.nix | 72 +++++++++++++++++++++++++++++++--
 1 file changed, 68 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/matrix/draupnir.nix b/nixos/tests/matrix/draupnir.nix
index 1870483fe116..5a23db921acd 100644
--- a/nixos/tests/matrix/draupnir.nix
+++ b/nixos/tests/matrix/draupnir.nix
@@ -70,6 +70,7 @@
             }
             ''
               import asyncio
+              import time
               from nio import AsyncClient, MatrixRoom, RoomMemberEvent, RoomMessageNotice
 
 
@@ -78,7 +79,13 @@
 
                   async def member_callback(room: MatrixRoom, event: RoomMemberEvent) -> None:
                       if event.membership == "join" and event.sender == "@draupnir:homeserver":
-                          print("Got draupnir join event, sending '!draupnir status'")
+                          print("Got draupnir join event!")
+
+                  async def message_callback(room: MatrixRoom, event: RoomMessageNotice) -> None:
+                      print(f"{event.sender}:\n{event.body}" if "\n" in event.body else f"{event.sender}: {event.body}")
+
+                      if event.sender == "@draupnir:homeserver" and "Startup complete." in event.body:
+                          print("Draupnir reported ready, sending '!draupnir status'")
                           await client.room_send(
                               room_id=room.room_id,
                               message_type="m.room.message",
@@ -88,9 +95,53 @@
                               }
                           )
 
-                  async def message_callback(room: MatrixRoom, event: RoomMessageNotice) -> None:
-                      print(f"{event.sender}: {event.body}")
-                      if event.sender == "@draupnir:homeserver" and "Repository: " in event.source["content"]["body"] and "Version: " in event.source["content"]["body"]:
+                      if event.sender == "@draupnir:homeserver" and "Repository: " in event.body and "Version: " in event.body:
+                          print("Got status reply, creating policy list")
+                          await client.room_send(
+                              room_id=room.room_id,
+                              message_type="m.room.message",
+                              content={
+                                  "msgtype": "m.text",
+                                  "body": "!draupnir list create test test"
+                              }
+                          )
+
+                          time.sleep(3)
+                          print("Surely it's done by now (couldnt find a good way to trigger the next step), protecting a room")
+
+                          await client.room_send(
+                              room_id=room.room_id,
+                              message_type="m.room.message",
+                              content={
+                                  "msgtype": "m.text",
+                                  "body": "!draupnir rooms add #protected:homeserver"
+                              }
+                          )
+                          time.sleep(3)
+                          print("Surely it's done by now (there's no text reply), sending a ban command")
+
+                          await client.room_send(
+                              room_id=room.room_id,
+                              message_type="m.room.message",
+                              content={
+                                  "msgtype": "m.text",
+                                  "body": "!draupnir ban @bad:homeserver test spam"
+                              }
+                          )
+                          time.sleep(3)
+                          print("Surely it's done by now (there's no text reply), sending a server ban command")
+
+                          await client.room_send(
+                              room_id=room.room_id,
+                              message_type="m.room.message",
+                              content={
+                                  "msgtype": "m.text",
+                                  "body": "!draupnir ban meow test spam"
+                              }
+                          )
+                          time.sleep(3)
+                          print("Surely it's done by now (there's no text reply), assuming all is good")
+
                           await client.close()
                           exit(0)
 
@@ -112,6 +163,19 @@
                   )
                   print(room)
 
+                  protectedRoom = await client.room_create(
+                      name="Protected",
+                      alias="protected",
+                      invite=["@draupnir:homeserver"],
+                      power_level_override={
+                          "users": {
+                              "@draupnir:homeserver": 100,
+                              "@moderator:homeserver": 100,
+                          }
+                      }
+                  )
+                  print(protectedRoom)
+
                   print(await client.join(room.room_id))
 
                   await client.sync_forever(timeout=30000)
