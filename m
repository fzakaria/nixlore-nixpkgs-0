From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: set default package version to 1.8 right now it defaults to the EOL version 1.4, so we should point to the current 1.8 release for unstable
Date: Sun, 04 Jan 2026 16:31:46 +0000
Message-ID: <476894.patch.ff5558d82815@nixpkgs.nixlore.dev>
In-Reply-To: <476894@nixpkgs.nixlore.dev>
References: <476894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476894/commits/ff5558d82815a50fb9a6a3765d3690215cc3e1d2
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index f0c6e836194d..1764a89f2c47 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -865,8 +865,8 @@ in
     services.kanidm.package =
       let
         pkg =
-          if lib.versionAtLeast config.system.stateVersion "24.11" then
-            pkgs.kanidm_1_4
+          if lib.versionAtLeast config.system.stateVersion "26.05" then
+            pkgs.kanidm_1_8
           else
             lib.warn "No default kanidm package found for stateVersion = '${config.system.stateVersion}'. Using unpinned version. Consider setting `services.kanidm.package = pkgs.kanidm_1_x` to avoid upgrades introducing breaking changes." pkgs.kanidm;
       in
