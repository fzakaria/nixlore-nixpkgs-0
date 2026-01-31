From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: remove pkexec setuid wrapper
Date: Sat, 31 Jan 2026 15:40:59 +0000
Message-ID: <485657.patch.1288af5a9782@nixpkgs.nixlore.dev>
In-Reply-To: <485657@nixpkgs.nixlore.dev>
References: <485657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485657/commits/1288af5a978298b6345cdfa80dbd865ca03411c4
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index ca0a88246528..bb5e3d4692f7 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -96,13 +96,6 @@ in
 
     security.pam.services.polkit-1 = { };
 
-    security.wrappers.pkexec = {
-      setuid = true;
-      owner = "root";
-      group = "root";
-      source = "${cfg.package.bin}/bin/pkexec";
-    };
-
     systemd.tmpfiles.rules = [
       # Probably no more needed, clean up
       "R /var/lib/polkit-1"
