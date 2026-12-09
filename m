From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/tmpfiles: gate systemd-nspawn.conf on machined
Date: Wed, 09 Dec 2026 21:08:09 +0000
Message-ID: <600022.patch.ba2e15c7d98c@nixpkgs.nixlore.dev>
In-Reply-To: <600022@nixpkgs.nixlore.dev>
References: <600022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600022/commits/ba2e15c7d98cacb9296238c8f726db07c98d8495
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/tmpfiles.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 20c3fc23a9f1..69d1628c85f0 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -326,7 +326,7 @@ in
         ln -s "${systemd}/example/tmpfiles.d/static-nodes-permissions.conf"
         ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
         ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
-        ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"
+        ${optionalString systemd.withMachined ''ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"''}
         ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
         ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
         ln -s "${systemd}/example/tmpfiles.d/var.conf"
