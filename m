From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] nixos/tests/matrix-continuwuity: wrap sync filter in filter data class
Date: Mon, 28 Sep 2026 08:07:43 +0000
Message-ID: <567772.patch.a25a7ff15604@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772/commits/a25a7ff15604063fb18ed217409e6dff0298399b
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the filter is sent to the sync endpoint properly. Originally found this shortcoming of the refactored test in my personal package repository, this commit upstreams the fix. Continuwuity just ignores incorrect sync filters, so this just exists for completeness.

(cherry picked from commit 0949151f36f81cb13be43ac44ce27c043e084194)
---
 nixos/tests/matrix/continuwuity.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/matrix/continuwuity.nix b/nixos/tests/matrix/continuwuity.nix
index 80c46fb21362..f84d0bd39c20 100644
--- a/nixos/tests/matrix/continuwuity.nix
+++ b/nixos/tests/matrix/continuwuity.nix
@@ -29,7 +29,7 @@ in
             import asyncio
 
             from mautrix.client import Client
-            from mautrix.types import EventType, RoomFilter
+            from mautrix.types import EventType, RoomFilter, Filter
 
 
             async def main() -> None:
@@ -66,7 +66,7 @@ in
                     received.set()
 
                 client.add_event_handler(EventType.ROOM_MESSAGE, on_message)
-                sync_task = client.start(RoomFilter(rooms=[room_id]))
+                sync_task = client.start(Filter(room=RoomFilter(rooms=[room_id])))
 
                 await client.send_text(room_id, msg)
 
