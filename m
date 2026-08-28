From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] linux-builder-vz: require store registration for boot
Date: Fri, 28 Aug 2026 03:26:11 +0000
Message-ID: <557239.patch.b726f29a3c3f@nixpkgs.nixlore.dev>
In-Reply-To: <557239@nixpkgs.nixlore.dev>
References: <557239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557239/commits/b726f29a3c3f22d1c4628131fba31fa6a92cd4e4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This guarantees that the builder will never boot without prepared nixdb.
---
 nixos/modules/virtualisation/vm-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vm-base.nix b/nixos/modules/virtualisation/vm-base.nix
index 746e344046c0..0670a83baabd 100644
--- a/nixos/modules/virtualisation/vm-base.nix
+++ b/nixos/modules/virtualisation/vm-base.nix
@@ -136,7 +136,7 @@ in
     systemd.services.register-nix-paths = lib.mkIf config.nix.enable {
       # Runs early so the store DB is populated first; `--load-db` needs no daemon.
       unitConfig.DefaultDependencies = false;
-      wantedBy = [ "sysinit.target" ];
+      requiredBy = [ "sysinit.target" ];
       before = [
         "sysinit.target"
         "shutdown.target"
