From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/froide-govplan: Increase startup timeout
Date: Tue, 15 Jul 2025 08:20:04 +0000
Message-ID: <425325.patch.fed81c9355ec@nixpkgs.nixlore.dev>
In-Reply-To: <425325@nixpkgs.nixlore.dev>
References: <425325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425325/commits/fed81c9355eca6c4c4383a67f68b9b159345d9cb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6e3516544e5754483496a5f6aa9c3d9e64932f3)
---
 nixos/modules/services/web-apps/froide-govplan.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/froide-govplan.nix b/nixos/modules/services/web-apps/froide-govplan.nix
index 71e77c6f66db..a2b03f4a6a45 100644
--- a/nixos/modules/services/web-apps/froide-govplan.nix
+++ b/nixos/modules/services/web-apps/froide-govplan.nix
@@ -182,6 +182,7 @@ in
             StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/froide-govplan") "froide-govplan";
             User = "govplan";
             Group = "govplan";
+            TimeoutStartSec = "5m";
           };
           after = [
             "postgresql.service"
