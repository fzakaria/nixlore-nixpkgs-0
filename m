From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soteria: add polkit-agent-helper wrapper this was provided by the polkit module until recently but that was droppednixos/soteria: add polkit-agent-helper wrapper
Date: Sat, 31 Jan 2026 15:31:12 +0000
Message-ID: <485655.patch.5f9c0e8c972c@nixpkgs.nixlore.dev>
In-Reply-To: <485655@nixpkgs.nixlore.dev>
References: <485655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485655/commits/5f9c0e8c972c0e79a049bd07cdc675cabfb024a0
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/soteria.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/security/soteria.nix b/nixos/modules/security/soteria.nix
index 1e2b59e5714d..62a8b14e2078 100644
--- a/nixos/modules/security/soteria.nix
+++ b/nixos/modules/security/soteria.nix
@@ -29,6 +29,13 @@ in
     security.polkit.enable = true;
     environment.systemPackages = [ cfg.package ];
 
+    security.wrappers.polkit-agent-helper-1 = {
+      setuid = true;
+      owner = "root";
+      group = "root";
+      source = "${config.security.polkit.package.out}/lib/polkit-1/polkit-agent-helper-1";
+    };
+
     systemd.user.services.polkit-soteria = {
       description = "Soteria, Polkit authentication agent for any desktop environment";
 
