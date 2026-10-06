From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/virtualisation/qemu-vm: allow proper overriding of networkingOptions
Date: Tue, 06 Oct 2026 13:59:55 +0000
Message-ID: <570890.patch.5bbfeef6aab9@nixpkgs.nixlore.dev>
In-Reply-To: <570890@nixpkgs.nixlore.dev>
References: <570890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570890/commits/5bbfeef6aab9267b504fa5f8ef7819f75fcab3c6
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously networkingOptions would still contain the default value when
overriding, making the use of lib.mkForce required.
---
 nixos/modules/virtualisation/qemu-vm.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 40f9db9b7107..a7e9f56480b1 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -832,7 +832,6 @@ in
 
       networkingOptions = mkOption {
         type = types.listOf types.str;
-        default = [ ];
         example = [
           "-net nic,netdev=user.0,model=virtio"
           "-netdev user,id=user.0,\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
@@ -1293,7 +1292,7 @@ in
         );
         restrictNetworkOption = lib.optionalString cfg.restrictNetwork "restrict=on,";
       in
-      [
+      lib.mkDefault [
         "-net nic,netdev=user.0,model=virtio"
         "-netdev user,id=user.0,${forwardingOptions}${restrictNetworkOption}\"$QEMU_NET_OPTS\""
       ];
