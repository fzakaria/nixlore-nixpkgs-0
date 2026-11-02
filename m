From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matterjs-server: fix pings always failing
Date: Mon, 02 Nov 2026 18:09:49 +0000
Message-ID: <582338.patch.a084b89e3fcb@nixpkgs.nixlore.dev>
In-Reply-To: <582338@nixpkgs.nixlore.dev>
References: <582338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582338/commits/a084b89e3fcb123aa50e440c90e8d74c89d48973
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

matterjs-server uses ping from iputils on linux to ping e.g. thread
matter nodes. ping was previously not in the PATH of the service, add it
to the PATH.
ping from iputils uses capset and setuid syscalls to drop privileges.
The services previously filtered out all `@privileged` syscalls, causing
ping to fail with SIGSYS, even when it is in PATH. Allow specifically
capset and setuid for ping, but keep filtering out the rest of
`@privileged`.
Also set an empty `CapabilityBoundingSet=` when not using
`bluetoothSupport`.

Fixes https://github.com/NixOS/nixpkgs/issues/582072
---
 .../services/home-automation/matterjs-server.nix       | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
index 874572600712..b46b0aadf707 100644
--- a/nixos/modules/services/home-automation/matterjs-server.nix
+++ b/nixos/modules/services/home-automation/matterjs-server.nix
@@ -62,6 +62,8 @@ in
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
 
+      path = [ pkgs.iputils ];
+
       serviceConfig =
         let
           bluetoothCaps = [
@@ -87,8 +89,8 @@ in
           DynamicUser = true;
 
           # Required for interaction with hci devices and bluetooth sockets
-          AmbientCapabilities = lib.optionals cfg.bluetoothSupport bluetoothCaps;
-          CapabilityBoundingSet = lib.optionals cfg.bluetoothSupport bluetoothCaps;
+          AmbientCapabilities = if cfg.bluetoothSupport then bluetoothCaps else [ "" ];
+          CapabilityBoundingSet = if cfg.bluetoothSupport then bluetoothCaps else [ "" ];
           LockPersonality = true;
           NoNewPrivileges = true;
           PrivateTmp = true;
@@ -117,6 +119,10 @@ in
           SystemCallFilter = [
             "@system-service"
             "~@privileged"
+
+            # ping from iputils (used for pinging nodes) needs this to drop privileges
+            "capset"
+            "setuid"
           ];
           UMask = "0077";
         };
