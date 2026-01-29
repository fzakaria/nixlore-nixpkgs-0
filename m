From: "Marcel Sackermann" <marcel@m0gg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirt-guests: remove unexpected service dependency on libvirtd.service
Date: Thu, 29 Jan 2026 21:39:02 +0000
Message-ID: <485146.patch.a21ce409cfb9@nixpkgs.nixlore.dev>
In-Reply-To: <485146@nixpkgs.nixlore.dev>
References: <485146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485146/commits/a21ce409cfb9c70452eed486b2e7f3c2d9677ac7
X-GitHub-Login: m0gg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove service dependency that caused VMs to get suspended/shudown on libvirtd service stop/restart.

This behaviour is unexpected. The `libvirt-guests.service` is expected
to suspend/shutdown libvirt guests on host system shutdown - not on
libvirtd service shutdown.

this resolves https://github.com/NixOS/nixpkgs/issues/485136
---
 nixos/modules/virtualisation/libvirtd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 6d739cb0fa3d..737ff8d55e0a 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -549,7 +549,6 @@ in
 
     systemd.services.libvirt-guests = {
       wantedBy = [ "multi-user.target" ];
-      requires = [ "libvirtd.service" ];
       after = [ "libvirtd.service" ];
       path = with pkgs; [
         coreutils
