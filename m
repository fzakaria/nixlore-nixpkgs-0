From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: Add udev rule for uinput device
Date: Wed, 18 Mar 2026 13:42:15 +0000
Message-ID: <501024.patch.768941d659c4@nixpkgs.nixlore.dev>
In-Reply-To: <501024@nixpkgs.nixlore.dev>
References: <501024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501024/commits/768941d659c429c70463b8bbb5a1a9915ac2f21b
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sunshine.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 61c6bdf387b7..5e8f60a74572 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -150,6 +150,9 @@ in
     boot.kernelModules = [ "uinput" ];
 
     services.udev.packages = [ cfg.package ];
+    services.udev.extraRules = ''
+      KERNEL=="uinput", GROUP="input", MODE="0660"
+    '';
 
     services.avahi = {
       enable = mkDefault true;
