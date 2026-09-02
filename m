From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 93/93] home-assistant-custom-components.gtfs-realtime: fix tests
Date: Wed, 02 Sep 2026 20:40:52 +0000
Message-ID: <559280.patch.9cc68fa880d0@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/9cc68fa880d06c53173358253cef8954e20a879b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/gtfs-realtime/package.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
index 20e26d5ed1f4..d6c19559c7cb 100644
--- a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -30,9 +30,9 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
   ];
 
-  pytestFlags = [
-    # delete unused snapshots in 0.4.8 release
-    "--snapshot-update"
+  disabledTests = [
+    # calls async_get_device with deprecated via_device=
+    "test_call_card_creator"
   ];
 
   ignoreVersionRequirement = [ "gtfs_station_stop" ];
