From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] nixos/systemd: use 'or false' for security.polkit.enable read
Date: Tue, 07 Apr 2026 18:19:59 +0000
Message-ID: <507676.patch.a08db1a1c31a@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/a08db1a1c31a6b8acc728a032f9c515da4409903
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.security.polkit.enable is defined in security/polkit.nix.
Guard the read in security.pam.services.systemd-run0 so systemd.nix
works without polkit.nix loaded.
---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 1c33d9143e5e..9b10b6e70ac6 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -888,7 +888,7 @@ in
     # permission to run the command. This next part is only enabled if polkit is enabled because the
     # error that we’re trying to avoid can’t possibly happen if polkit isn’t enabled. When polkit isn’t
     # enabled, run0 will fail before it even tries to run the command.
-    security.pam.services = mkIf config.security.polkit.enable {
+    security.pam.services = mkIf (config.security.polkit.enable or false) {
       systemd-run0 = {
         # Upstream config: https://github.com/systemd/systemd/blob/main/src/run/systemd-run0.in
         setLoginUid = true;
