From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: restart service
Date: Sun, 28 Jun 2026 16:41:11 +0000
Message-ID: <536362.patch.677db6c39bcb@nixpkgs.nixlore.dev>
In-Reply-To: <536362@nixpkgs.nixlore.dev>
References: <536362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536362/commits/677db6c39bcb4b62532acf664676f3fb2e5ca194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6b3c09229fd2ee34546ee6389d873a01a17b48a)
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
