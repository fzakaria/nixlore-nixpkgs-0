From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualboxGuest: Allow using the mainline kernel modules
Date: Thu, 30 Oct 2025 04:50:15 +0000
Message-ID: <456904.patch.e1e761dd8d79@nixpkgs.nixlore.dev>
In-Reply-To: <456904@nixpkgs.nixlore.dev>
References: <456904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456904/commits/e1e761dd8d79c167d1cb6fb76ab4c661d9d5dfc6
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/virtualisation/virtualbox-guest.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index 66b0aeb83c7a..2cc4ab466848 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -95,6 +95,8 @@ in
       type = lib.types.bool;
       description = "Whether to load vboxsf";
     };
+
+    useMainlineKernelModules = lib.mkEnableOption "use the kernel modules available in mainline Linux";
   };
 
   ###### implementation
@@ -111,7 +113,7 @@ in
 
         environment.systemPackages = [ kernel.virtualboxGuestAdditions ];
 
-        boot.extraModulePackages = [ kernel.virtualboxGuestAdditions ];
+        boot.extraModulePackages = [ ] ++ lib.mkIf (!cfg.useMainlineKernelModules) kernel.virtualboxGuestAdditions;
 
         systemd.services.virtualbox = {
           description = "VirtualBox Guest Services";
