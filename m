From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: restart service
Date: Thu, 25 Jun 2026 09:53:57 +0000
Message-ID: <535221.patch.b6b3c09229fd@nixpkgs.nixlore.dev>
In-Reply-To: <535221@nixpkgs.nixlore.dev>
References: <535221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535221/commits/b6b3c09229fd2ee34546ee6389d873a01a17b48a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 8dac1de5c574..628fb09ed156 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -300,6 +300,7 @@ in
       serviceConfig = {
         Type = "notify";
         ExecStart = "${chronyPkg}/bin/chronyd ${toString chronyFlags}";
+        Restart = "on-failure";
 
         # Proc filesystem
         ProcSubset = "pid";
