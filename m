From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/lasuite-docs: fully shut down Collaboration-server if !enable
Date: Sat, 10 Oct 2026 22:07:24 +0000
Message-ID: <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618/commits/5cebb1d3ef34a000e9d965a949f685cbde4deec2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-docs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 5cd6997138ab..36df32692e29 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -707,7 +707,7 @@ in
       // commonServiceConfig;
     };
 
-    systemd.services.lasuite-docs-collaboration-server = {
+    systemd.services.lasuite-docs-collaboration-server = lib.mkIf cfg.collaborationServer.enable {
       description = "Docs Collaboration Server from SuiteNumérique";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
