From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pretalx: use finalPackage consistently
Date: Thu, 04 Dec 2025 13:35:16 +0000
Message-ID: <467830.patch.90d82015ac2d@nixpkgs.nixlore.dev>
In-Reply-To: <467830@nixpkgs.nixlore.dev>
References: <467830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467830/commits/90d82015ac2daee07d15c5b0dffe2825bf90f89d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb84dd09b3c7f1cd260c9c23b837032c722b43fa)
---
 nixos/modules/services/web-apps/pretalx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index 6ab037efb114..1fae59517aba 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -456,7 +456,7 @@ in
           preStart =
             let
               versionString = lib.concatStringsSep "\n" (
-                [ "pretalx-${cfg.finalPackage.version}" ]
+                [ "pretalx-${finalPackage.version}" ]
                 ++ map (plugin: "${plugin.pname}-${plugin.version}") cfg.plugins
               );
             in
