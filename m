From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/network-interfaces: type IP addresses for addrOpts
Date: Sun, 07 Sep 2025 13:52:35 +0000
Message-ID: <440943.patch.5fa920b83b69@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943/commits/5fa920b83b697e879aa965c0b68bdc0fe7f9a0cc
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 09b6cec4e7ea..3ba3de14e47a 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -68,13 +68,18 @@ let
   # We must escape interfaces due to the systemd interpretation
   subsystemDevice = interface: "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
 
+  addrTypeDynamic =
+    v:
+    assert v == 4 || v == 6;
+    if v == 4 then lib.types.address.ipv4 else lib.types.address.ipv6;
+
   addrOpts =
     v:
     assert v == 4 || v == 6;
     {
       options = {
         address = mkOption {
-          type = types.str;
+          type = addrTypeDynamic v;
           description = ''
             IPv${toString v} address of the interface. Leave empty to configure the
             interface using DHCP.
