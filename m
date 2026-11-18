From: "TimaFrolov" <tima1911@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jitsi-videobridge: launch after prosody
Date: Wed, 18 Nov 2026 12:14:02 +0000
Message-ID: <589904.patch.31035cec58c0@nixpkgs.nixlore.dev>
In-Reply-To: <589904@nixpkgs.nixlore.dev>
References: <589904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589904/commits/31035cec58c076e3e2cfb84e5b2268c6f6bb904e
X-GitHub-Login: TimaFrolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, if videobridge launches before prosody, jitsi will give
"Something went wrong" page after two people connect. (See #117212)

The official docker compose seems to agree that this should be in
dependency list:
https://github.com/jitsi/docker-jitsi-meet/blob/ae054fa1c8abe1845d56a97478bc70bec5b63332/docker-compose.yml#L547)

Resolves #117212
---
 nixos/modules/services/networking/jitsi-videobridge.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/jitsi-videobridge.nix b/nixos/modules/services/networking/jitsi-videobridge.nix
index bd9692e6338a..9016965d6143 100644
--- a/nixos/modules/services/networking/jitsi-videobridge.nix
+++ b/nixos/modules/services/networking/jitsi-videobridge.nix
@@ -259,7 +259,10 @@ in
       {
         aliases = [ "jitsi-videobridge.service" ];
         description = "Jitsi Videobridge";
-        after = [ "network.target" ];
+        after = [
+          "network.target"
+          "prosody.service"
+        ];
         wantedBy = [ "multi-user.target" ];
 
         environment.JAVA_SYS_PROPS = attrsToArgs jvbProps;
