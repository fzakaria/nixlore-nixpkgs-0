From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: apply localMacAddress to extra veths
Date: Sun, 06 Sep 2026 19:54:21 +0000
Message-ID: <560661.patch.14596a093fba@nixpkgs.nixlore.dev>
In-Reply-To: <560661@nixpkgs.nixlore.dev>
References: <560661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560661/commits/14596a093fbab6f2df318ba1e16ee529844795cd
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The container init script only set the MAC address of the main
interface, so localMacAddress on extraVeths was silently ignored.

Fixes #531758

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 nixos/modules/virtualisation/nixos-containers.nix | 3 +++
 nixos/tests/containers-extra_veth.nix             | 7 ++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 9b595b030024..a5da87d7607a 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -27,6 +27,9 @@ let
       renderExtraVeth = (
         name: cfg: ''
           echo "Bringing ${name} up"
+          ${optionalString (cfg.localMacAddress != null) ''
+            ip link set dev ${name} address ${cfg.localMacAddress}
+          ''}
           ip link set dev ${name} up
           ${optionalString (cfg.localAddress != null) ''
             echo "Setting ip for ${name}"
diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
index fe8b3873afcb..6657c7f501a6 100644
--- a/nixos/tests/containers-extra_veth.nix
+++ b/nixos/tests/containers-extra_veth.nix
@@ -55,6 +55,7 @@
           veth1 = {
             hostBridge = "br1";
             localAddress = "192.168.1.100/24";
+            localMacAddress = "02:00:00:00:00:01";
           };
           veth2 = {
             hostAddress = "192.168.2.1";
@@ -77,9 +78,9 @@
         assert "up" in machine.succeed("nixos-container status webserver")
 
     with subtest("Ensure that the veths are inside the container"):
-        assert "state UP" in machine.succeed(
-            "nixos-container run webserver -- ip link show veth1"
-        )
+        veth1 = machine.succeed("nixos-container run webserver -- ip link show veth1")
+        assert "state UP" in veth1
+        assert "02:00:00:00:00:01" in veth1
         assert "state UP" in machine.succeed(
             "nixos-container run webserver -- ip link show veth2"
         )
