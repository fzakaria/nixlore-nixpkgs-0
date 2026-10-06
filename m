From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] virtualboxGuestAdditions: use package override when loading kernel package
Date: Tue, 06 Oct 2026 11:04:43 +0000
Message-ID: <570842.patch.63f351137136@nixpkgs.nixlore.dev>
In-Reply-To: <570842@nixpkgs.nixlore.dev>
References: <570842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570842/commits/63f351137136b3686e320226ecc2c25d857f8913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15c689c7e088d31d793e888043498bcc3047b9d0)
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
