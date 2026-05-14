From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/36] nixos/systemd: install soft-reboot units
Date: Thu, 14 May 2026 15:42:20 +0000
Message-ID: <520129.patch.9c6c7af4b8e2@nixpkgs.nixlore.dev>
In-Reply-To: <520129@nixpkgs.nixlore.dev>
References: <520129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520129/commits/9c6c7af4b8e226c1b7edbec68910266f143282f3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows running systemctl soft-reboot, to only reboot userspace not full reboot with the kernel included.

Signed-off-by: Hadi Chokr <hadichokr@icloud.com>
---
 nixos/modules/system/boot/systemd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index de2168281c80..9c230e11960a 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -143,6 +143,8 @@ let
     "final.target"
     "kexec.target"
     "systemd-kexec.service"
+    "soft-reboot.target"
+    "systemd-soft-reboot.service"
   ]
   ++ lib.optional cfg.package.withUtmp "systemd-update-utmp.service"
   ++ [
