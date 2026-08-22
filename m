From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/redmine: RuntimeDirectoryMode
Date: Sat, 22 Aug 2026 00:27:33 +0000
Message-ID: <555256.patch.d1a4b12ca854@nixpkgs.nixlore.dev>
In-Reply-To: <555256@nixpkgs.nixlore.dev>
References: <555256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555256/commits/d1a4b12ca8543d1f158f31b1465238640501504f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 6ded0f7e8861..6f3dc1f3fa25 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -462,7 +462,7 @@ in
         WorkingDirectory = "${cfg.package}/share/redmine";
         ExecStart = "${bundle} exec rails server -u webrick -e production -b ${toString cfg.address} -p ${toString cfg.port}";
         RuntimeDirectory = "redmine";
-        RuntimeDirectoryMode = "0750";
+        RuntimeDirectoryMode = "0700";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         LockPersonality = true;
