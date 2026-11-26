From: "vicgeentor" <git@vicgeentor.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: fix hardcoded dataDir
Date: Thu, 26 Nov 2026 11:09:48 +0000
Message-ID: <593568.patch.7d761aaa0c07@nixpkgs.nixlore.dev>
In-Reply-To: <593568@nixpkgs.nixlore.dev>
References: <593568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593568/commits/7d761aaa0c07657dfd50af113e7b1a7a25c4ccb7
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pangolin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index c0f905c19342..dc910a680c8e 100644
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
