From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: Trim trailing newline from secretSettings file contents
Date: Sat, 18 Oct 2025 08:47:15 +0000
Message-ID: <453162.patch.7dc3d4615599@nixpkgs.nixlore.dev>
In-Reply-To: <453162@nixpkgs.nixlore.dev>
References: <453162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453162/commits/7dc3d4615599cf323182b3fab7725f5e89eb18ca
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 5d89a2757863..dd01dbd7c66c 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -415,7 +415,7 @@ in
           lib.mapAttrsToListRecursive (attrPath: _: ''
             tmp="$(mktemp)"
             ${lib.getExe pkgs.jq} --rawfile secret "$CREDENTIALS_DIRECTORY/${attrPathToIndex attrPath}" \
-              '${attrPathToIndex attrPath} = $secret' /run/immich/config.json > "$tmp"
+              '${attrPathToIndex attrPath} = ($secret | rtrimstr("\n"))' /run/immich/config.json > "$tmp"
             mv "$tmp" /run/immich/config.json
           '') cfg.secretSettings
         )
