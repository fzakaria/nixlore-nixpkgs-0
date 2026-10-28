From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: Allow jukebox mode to work
Date: Wed, 28 Oct 2026 04:00:56 +0000
Message-ID: <579919.patch.ac95ca29d091@nixpkgs.nixlore.dev>
In-Reply-To: <579919@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919/commits/ac95ca29d091ed1ad7889cf356c3eecc4a1cc37d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 9ecdb0bfe770..d642965b140f 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -14,6 +14,7 @@ let
     mkChangedOptionModule
     maintainers
     optionalString
+    optionalAttrs
     findFirst
     attrValues
     ;
@@ -245,7 +246,6 @@ in
               "AF_INET6"
             ];
             RestrictNamespaces = true;
-            PrivateDevices = true;
             PrivateUsers = true;
             ProtectClock = true;
             ProtectControlGroups = true;
@@ -264,6 +264,21 @@ in
             MemoryDenyWriteExecute = false;
             UMask = "0066";
             ProtectHostname = true;
+          }
+          // optionalAttrs (!(cfg.settings.Jukebox.Enabled or false)) {
+            # Implemented via kernel mount namespaces
+            # systemd says to use when you want to block all devices
+            PrivateDevices = true;
+          }
+          // optionalAttrs (cfg.settings.Jukebox.Enabled or false) {
+            # Jukebox needs access to sound devices.
+            #
+            # Implemented via eBPF
+            # I'm not quite sure the difference between alsa devices and sound devices.
+            DeviceAllow = [
+              "char-alsa rw"
+              "char-sound rw"
+            ];
           };
         };
       };
