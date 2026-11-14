From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/draupnir: fix room version 12 compatibility
Date: Sat, 14 Nov 2026 16:29:04 +0000
Message-ID: <588259.patch.ea6c2393df41@nixpkgs.nixlore.dev>
In-Reply-To: <588259@nixpkgs.nixlore.dev>
References: <588259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588259/commits/ea6c2393df41705609abe71907fd3b833ad49de0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synapse bumped its room version default to 12 in [v1.162], which
already grants the room creator a special infinite power level.

~~~
synapse.http.server: [POST-13] <SynapseRequest at 0x7df34841a720 method='POST' uri='/_matrix/client/v3/createRoom' clientproto='HTTP/1.1' site='8008'> SynapseError: 400 - Creator user @moderator:homeserver must not appear in content.users
~~~

[v1.162]: dd3e5a7f40a149fe2ba9f10695bf88c19d629d53

(cherry picked from commit d1d8b61f34b5cd22c5e83789d72a48e40df60796)
---
 nixos/tests/matrix/draupnir.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/matrix/draupnir.nix b/nixos/tests/matrix/draupnir.nix
index 5a23db921acd..48c5591942d3 100644
--- a/nixos/tests/matrix/draupnir.nix
+++ b/nixos/tests/matrix/draupnir.nix
@@ -157,7 +157,6 @@
                       power_level_override={
                           "users": {
                               "@draupnir:homeserver": 100,
-                              "@moderator:homeserver": 100,
                           }
                       }
                   )
@@ -170,7 +169,6 @@
                       power_level_override={
                           "users": {
                               "@draupnir:homeserver": 100,
-                              "@moderator:homeserver": 100,
                           }
                       }
                   )
