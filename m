From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: further systemd unit hardening
Date: Wed, 05 Aug 2026 09:01:11 +0000
Message-ID: <549463.patch.0d8ee6dbfe45@nixpkgs.nixlore.dev>
In-Reply-To: <549463@nixpkgs.nixlore.dev>
References: <549463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549463/commits/0d8ee6dbfe45928965086d0de003b4ff3008f91f
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/minecraft-server.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index e92db9c1c11a..9b01d1f25bf2 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -237,6 +237,7 @@ in
         CapabilityBoundingSet = [ "" ];
         DeviceAllow = [ "" ];
         LockPersonality = true;
+        NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateTmp = true;
         PrivateUsers = true;
@@ -248,6 +249,8 @@ in
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
+        ProtectSystem = "full";
+        RemoveIPC = true;
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
@@ -256,6 +259,14 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@chown"
+          "~@keyring"
+          "~@resources"
+          "~@setuid"
+          "~@privileged"
+        ];
         UMask = "0077";
       };
 
