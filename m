From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] virtualboxGuestAdditions: use package override when loading kernel package
Date: Mon, 05 Oct 2026 08:59:44 +0000
Message-ID: <570438.patch.15c689c7e088@nixpkgs.nixlore.dev>
In-Reply-To: <570438@nixpkgs.nixlore.dev>
References: <570438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570438/commits/15c689c7e088d31d793e888043498bcc3047b9d0
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/virtualbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/virtualbox.nix b/nixos/modules/hardware/video/virtualbox.nix
index 614613d82d80..f13fcb2fa54c 100644
--- a/nixos/modules/hardware/video/virtualbox.nix
+++ b/nixos/modules/hardware/video/virtualbox.nix
@@ -15,7 +15,7 @@ in
     ];
 
     boot.extraModulePackages = [
-      kernelPackages.virtualboxGuestAdditions
+      config.virtualisation.virtualbox.guest.package
     ];
   };
 }
