From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/pgadmin: Ensure proper permissions for state directory
Date: Tue, 07 Oct 2025 00:36:41 +0000
Message-ID: <449299.patch.7e86ecfaf02f@nixpkgs.nixlore.dev>
In-Reply-To: <449299@nixpkgs.nixlore.dev>
References: <449299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449299/commits/7e86ecfaf02fcf22626961e31f96483fe97e9155
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/admin/pgadmin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index b6027203202a..07c727a773ea 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -224,6 +224,7 @@ in
         LogsDirectory = "pgadmin";
         LogsDirectoryMode = "750";
         StateDirectory = "pgadmin";
+        StateDirectoryMode = "750";
         ExecStart = "${cfg.package}/bin/pgadmin4";
         LoadCredential = [
           "initial_password:${cfg.initialPasswordFile}"
