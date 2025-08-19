From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "linux-builder: remove DNS hack for libslirp"
Date: Tue, 19 Aug 2025 03:00:15 +0000
Message-ID: <434893.patch.8603f4d9b046@nixpkgs.nixlore.dev>
In-Reply-To: <434893@nixpkgs.nixlore.dev>
References: <434893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434893/commits/8603f4d9b0464f24195145f1a21e94cd190a44a5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In libslirp 4.9.1, DNS resolution was fixed for mixed ipv4/ipv6
scenario.

The previous attempt to remove the hack was reverted because in some
scenarios, DNS resolution was still broken (specifically, when the host
DNS server used a non-standard port number (not 53).

This scenario is also fixed now (since 4.9.2). So we should be safe to
remove the hack now.

This reverts commit 6fa85aa6836994f0ac3e0be4690f43ddea33115d.
---
 nixos/modules/profiles/nix-builder-vm.nix    | 8 --------
 nixos/modules/profiles/nix-builder-vz-vm.nix | 2 --
 2 files changed, 10 deletions(-)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index aad75d2df96a..8a7c75f8bb9b 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -16,14 +16,6 @@
   ];
 
   config = {
-    # DNS fails for QEMU user networking (SLiRP) on macOS.  See:
-    #
-    # https://github.com/utmapp/UTM/issues/2353
-    #
-    # This works around that by using a public DNS server other than the DNS
-    # server that QEMU provides (normally 10.0.2.3)
-    networking.nameservers = [ "8.8.8.8" ];
-
     virtualisation = {
       forwardPorts = [
         {
diff --git a/nixos/modules/profiles/nix-builder-vz-vm.nix b/nixos/modules/profiles/nix-builder-vz-vm.nix
index 19e3e689a31e..8e6897a055a8 100644
--- a/nixos/modules/profiles/nix-builder-vz-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vz-vm.nix
@@ -8,8 +8,6 @@
 
   Main differences:
 
-  - `networking.nameservers = [ "8.8.8.8" ]` is not needed.
-    vz uses the host's NAT, which provides working DNS.
   - `virtualisation.graphics = false`: no display support in vz
   - `virtualisation.useNixStoreImage`: vz only supports nix store image
 */
