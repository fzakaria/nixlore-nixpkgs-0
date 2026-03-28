From: "Octavia Togami" <octavia.togami@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: use `--pipe` for nextcloud-occ systemd-run
Date: Sat, 28 Mar 2026 19:45:30 +0000
Message-ID: <504474.patch.da9d059017f5@nixpkgs.nixlore.dev>
In-Reply-To: <504474@nixpkgs.nixlore.dev>
References: <504474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504474/commits/da9d059017f538d470239ecdf9c9559ff8456047
X-GitHub-Login: octylFractal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the command function properly when run via other comamnds,
e.g. GNU `parallel`.
---
 nixos/modules/services/web-apps/nextcloud.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index d069480f3d70..a35f32f594ef 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -157,6 +157,7 @@ let
             --uid=nextcloud \
             --same-dir \
             --pty \
+            --pipe \
             --wait \
             --collect \
             --service-type=exec \
