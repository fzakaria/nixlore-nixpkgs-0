From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: allow /nixos-closure to always exist
Date: Thu, 10 Sep 2026 22:09:46 +0000
Message-ID: <562004.patch.e5601dfd5ceb@nixpkgs.nixlore.dev>
In-Reply-To: <562004@nixpkgs.nixlore.dev>
References: <562004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562004/commits/e5601dfd5ceba0f108f27130128d6af5df47c6a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink at /nixos-closure that is used by
initrd-nixos-activation is created by
initrd-find-nixos-closure, but there is no relationship declared
between the two services. In some environments, I've encountered issues
where systemd schedules initrd-nixos-activation before
initrd-find-nixos-closure, resulting in a nixos system that never leaves
the initrd. This change ensures that initrd-nixos-activation only runs
after /nixos-closure is populated.

(cherry picked from commit b3c789f62185b4fb6ce1024edaf58de3425e3257)
---
 nixos/modules/system/boot/systemd/initrd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 6a52b920c2e2..b8e2be955f16 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -763,7 +763,10 @@ in
       ];
 
       services.initrd-nixos-activation = lib.mkIf (!config.system.nixos-init.enable) {
-        after = [ "initrd-switch-root.target" ];
+        after = [
+          "initrd-find-nixos-closure.service"
+          "initrd-switch-root.target"
+        ];
         requiredBy = [ "initrd-switch-root.service" ];
         before = [ "initrd-switch-root.service" ];
         unitConfig.DefaultDependencies = false;
