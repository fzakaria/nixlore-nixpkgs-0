From: "Klaus Frank" <git@frank.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: add PortForwarding settings
Date: Mon, 10 Nov 2025 01:41:23 +0000
Message-ID: <460220.patch.bd706924cb52@nixpkgs.nixlore.dev>
In-Reply-To: <460220@nixpkgs.nixlore.dev>
References: <460220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460220/commits/bd706924cb52641fdad5ecea8ae0d54e1b6857bd
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index f1e27cbaa256..1343d36572a8 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -205,6 +205,16 @@ let
     type = with lib.types; listOf str;
     default = [ ];
   };
+  optionPortForwarding = lib.mkOption {
+    type = lib.types.bool;
+    default = false;
+    description = "Attempt UPnP and NAT-PMP forwarding for the DirPort and ORPort.";
+  };
+  optionPortForwardingHelper = lib.mkOption {
+    type = lib.types.str;
+    default = "tor-fw-helper";
+    description = "If PortForwarding is set, allows to overwrite the used helper.";
+  };
   optionORPort =
     optionName:
     lib.mkOption {
@@ -1063,6 +1073,8 @@ in
           options.PerConnBWBurst = optionBandwidth "PerConnBWBurst";
           options.PerConnBWRate = optionBandwidth "PerConnBWRate";
           options.PidFile = optionPath "PidFile";
+          options.PortForwarding = optionBool "PortForwarding";
+          options.PortForwardingHelper = optionString "PortForwardingHelper";
           options.ProtocolWarnings = optionBool "ProtocolWarnings";
           options.PublishHidServDescriptors = optionBool "PublishHidServDescriptors";
           options.PublishServerDescriptor = lib.mkOption {
@@ -1264,6 +1276,8 @@ in
         # by some hosting providers...
         DirPort = lib.mkForce [ ];
         ORPort = lib.mkForce [ ];
+        PortForwarding = lib.mkForce false;
+        PortForwardingHelper = lib.mkForce "tor-fw-helper";
         PublishServerDescriptor = lib.mkForce false;
       })
       (lib.mkIf (!cfg.client.enable) {
