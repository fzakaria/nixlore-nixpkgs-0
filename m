From: "EloToJaa" <elotoja@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duosec: fix pam
Date: Mon, 02 Feb 2026 09:37:11 +0000
Message-ID: <486213.patch.e7c198948862@nixpkgs.nixlore.dev>
In-Reply-To: <486213@nixpkgs.nixlore.dev>
References: <486213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486213/commits/e7c1989488621ee1a51f4c588cb83777cc0e8d06
X-GitHub-Login: EloToJaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/duosec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
index 3734bc89e402..5d241ea4e405 100644
--- a/nixos/modules/security/duosec.nix
+++ b/nixos/modules/security/duosec.nix
@@ -229,7 +229,7 @@ in
       '';
     };
 
-    systemd.services.pam-duo = lib.mkIf cfg.ssh.enable {
+    systemd.services.pam-duo = lib.mkIf cfg.pam.enable {
       wantedBy = [ "sysinit.target" ];
       before = [
         "sysinit.target"
