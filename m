From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zapret: fix examples
Date: Thu, 11 Sep 2025 11:03:01 +0000
Message-ID: <442014.patch.f0d91fc92805@nixpkgs.nixlore.dev>
In-Reply-To: <442014@nixpkgs.nixlore.dev>
References: <442014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442014/commits/f0d91fc92805fed31313a192195951f95653052d
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 44 ++++++++------------
 1 file changed, 18 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index ee4177736496..6d99be824ca3 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -26,13 +26,11 @@ in
     params = lib.mkOption {
       default = [ ];
       type = with lib.types; listOf str;
-      example = ''
-        [
-          "--dpi-desync=fake,disorder2"
-          "--dpi-desync-ttl=1"
-          "--dpi-desync-autottl=2"
-        ]
-      '';
+      example = [
+        "--dpi-desync=fake,disorder2"
+        "--dpi-desync-ttl=1"
+        "--dpi-desync-autottl=2"
+      ];
       description = ''
         Specify the bypass parameters for Zapret binary.
         There are no universal parameters as they vary between different networks, so you'll have to find them yourself.
@@ -44,14 +42,12 @@ in
     whitelist = lib.mkOption {
       default = [ ];
       type = with lib.types; listOf str;
-      example = ''
-        [
-          "youtube.com"
-          "googlevideo.com"
-          "ytimg.com"
-          "youtu.be"
-        ]
-      '';
+      example = [
+        "youtube.com"
+        "googlevideo.com"
+        "ytimg.com"
+        "youtu.be"
+      ];
       description = ''
         Specify a list of domains to bypass. All other domains will be ignored.
         You can specify either whitelist or blacklist, but not both.
@@ -63,11 +59,9 @@ in
     blacklist = lib.mkOption {
       default = [ ];
       type = with lib.types; listOf str;
-      example = ''
-        [
-          "example.com"
-        ]
-      '';
+      example = [
+        "example.com"
+      ];
       description = ''
         Specify a list of domains NOT to bypass. All other domains will be bypassed.
         You can specify either whitelist or blacklist, but not both.
@@ -124,12 +118,10 @@ in
     udpPorts = lib.mkOption {
       default = [ ];
       type = with lib.types; listOf str;
-      example = ''
-        [
-          "50000:50099"
-          "1234"
-        ]
-      '';
+      example = [
+        "50000:50099"
+        "1234"
+      ];
       description = ''
         List of UDP ports to route.
         Port ranges are delimited with a colon like this "50000:50099".
