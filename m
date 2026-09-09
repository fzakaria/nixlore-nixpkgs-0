From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/collabora-online: use structuredAttrs instead of passAsFile
Date: Wed, 09 Sep 2026 17:17:09 +0000
Message-ID: <561665.patch.63cf61504b2d@nixpkgs.nixlore.dev>
In-Reply-To: <561665@nixpkgs.nixlore.dev>
References: <561665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561665/commits/63cf61504b2d916c2d1ff2022cded1d2e33a7c6a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/collabora-online.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
index 122674b67110..5d5eb24aefe0 100644
--- a/nixos/modules/services/web-apps/collabora-online.nix
+++ b/nixos/modules/services/web-apps/collabora-online.nix
@@ -41,8 +41,9 @@ let
           pkgs.jq
           pkgs.yq-go
         ];
+        strictDeps = true;
         userConfig = builtins.toJSON { config = cfg.settings; };
-        passAsFile = [ "userConfig" ];
+        __structuredAttrs = true;
       }
       # Merge the cfg.settings into the default coolwsd.xml.
       # See https://github.com/CollaboraOnline/online/issues/10049.
@@ -53,10 +54,11 @@ let
            ${cfg.package}/etc/coolwsd/coolwsd.xml \
            > ./default_coolwsd.json
 
+        printf "%s" "$userConfig" | \
         jq '.[0] * .[1] | del(..|nulls)' \
            --slurp \
            ./default_coolwsd.json \
-           $userConfigPath \
+           - \
            > ./merged.json
 
         yq --output-format=xml \
