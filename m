From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/openthread-border-router: order after and require dbus.socket
Date: Wed, 21 Oct 2026 14:30:06 +0000
Message-ID: <576866.patch.c44572ef565b@nixpkgs.nixlore.dev>
In-Reply-To: <576866@nixpkgs.nixlore.dev>
References: <576866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576866/commits/c44572ef565bcde9227d6e708e37588c03eff175
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/openthread-border-router.nix       | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 8f94eb828908..9e2fec915ae0 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -208,8 +208,14 @@ in
       otbr-agent = {
         description = "OpenThread Border Router Agent";
         wantedBy = [ "multi-user.target" ];
-        requires = [ "network-online.target" ];
-        after = [ "network-online.target" ];
+        requires = [
+          "network-online.target"
+          "dbus.socket"
+        ];
+        after = [
+          "network-online.target"
+          "dbus.socket"
+        ];
         environment = {
           THREAD_IF = cfg.interfaceName;
         };
