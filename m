From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] bonfire: fix new way to set `assets/css/current_flavour_theme.css`
Date: Fri, 07 Aug 2026 02:45:57 +0000
Message-ID: <550073.patch.1fe6736dddab@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/1fe6736dddaba36df6b1f2ff2c345566666db3e3
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index f1d831bf5696..16204fceab28 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -842,10 +842,9 @@ beamPkgs.mixRelease (
           popd
         '') (lib.attrNames finalAttrs.passthru.yarnBerryOfflineCaches))
 
-        # Explanation: call lib/mix/tasks/sync_themes.ex
-        # See: justfile#_flavour_install ${finalAttrs.env.FLAVOUR}
+        # See: justfile#prepare-flavour-theme ${finalAttrs.env.FLAVOUR}
         ''
-          mix bonfire.sync_themes
+          sh -x ./prepare-flavour-theme.sh ${finalAttrs.env.FLAVOUR}
         ''
 
         # Explanation: install SQL migrations.
