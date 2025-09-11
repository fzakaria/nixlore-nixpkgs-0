From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-oomd: drop old `After=` dependency
Date: Thu, 11 Sep 2025 00:04:00 +0000
Message-ID: <441918.patch.17c2620bc492@nixpkgs.nixlore.dev>
In-Reply-To: <441918@nixpkgs.nixlore.dev>
References: <441918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441918/commits/17c2620bc4923f09f8cbf5061823ad3f0e37de15
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/oomd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
index 252758c6bcf6..e1599e6c1146 100644
--- a/nixos/modules/system/boot/systemd/oomd.nix
+++ b/nixos/modules/system/boot/systemd/oomd.nix
@@ -48,7 +48,6 @@ in
 
     systemd.services.systemd-oomd.after = [
       "swap.target" # TODO: drop after systemd v258
-      "systemd-sysusers.service" # TODO: drop after systemd v257.8
     ];
     systemd.services.systemd-oomd.wantedBy = [ "multi-user.target" ];
 
