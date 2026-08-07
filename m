From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/smartd: enable notify script on `ns.enable`
Date: Fri, 07 Aug 2026 23:36:42 +0000
Message-ID: <550343.patch.c83f7f7eddee@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/c83f7f7eddeed04e8f2fd429890d3968d22495d2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index e95b3c21e5f7..5aba9bd316cc 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -256,7 +256,7 @@ in
               ''}
             '';
 
-            notifyOpts = lib.optionalString (nm.enable || nw.enable || nx.enable) (
+            notifyOpts = lib.optionalString (nm.enable || ns.enable || nw.enable || nx.enable) (
               "-m <nomailer> -M exec ${smartdNotify} " + lib.optionalString cfg.notifications.test "-M test "
             );
 
