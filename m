From: "6e696e6f" <dev@6e696e6f.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pangolin: make use of dataDir for gerbil-wg0-fix-script instead of hardcoded /var/lib/pangolin
Date: Wed, 18 Feb 2026 18:23:17 +0000
Message-ID: <491829.patch.e8064b4a6e9e@nixpkgs.nixlore.dev>
In-Reply-To: <491829@nixpkgs.nixlore.dev>
References: <491829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491829/commits/e8064b4a6e9e9abe70a6e2ac1037af297f116cd8
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pangolin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 1dce42fdb2ad..8bbadc056f76 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -23,12 +23,12 @@ let
     # will not work if the interface is renamed
     # https://github.com/fosrl/newt/issues/37#issuecomment-3193385911
     text = ''
-      if [ ! -f /var/lib/pangolin/config/wg0 ]; then
+      if [ ! -f ${cfg.dataDir}/config/wg0 ]; then
           until ip l d wg0
           do
             sleep 2
           done
-          touch /var/lib/pangolin/config/wg0
+          touch ${cfg.dataDir}/config/wg0
           systemctl restart gerbil --no-block
       fi
     '';
