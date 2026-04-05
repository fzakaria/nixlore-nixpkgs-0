From: "Peter Schlangsen" <PeterSchlangsen@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stash: allow not setting a passwordFile with mutableSettings set to true
Date: Sun, 05 Apr 2026 16:05:59 +0000
Message-ID: <506984.patch.4b7e756e45ec@nixpkgs.nixlore.dev>
In-Reply-To: <506984@nixpkgs.nixlore.dev>
References: <506984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506984/commits/4b7e756e45ec94a8bd4b016556f3c6f721408164
X-GitHub-Login: PeterSchlangsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When passwordFile is null (the default), the ExecStartPre bash script
can't be built. Since it's possible to set a username and password later
through the UI, one should be able to leave this blank for an initial setup.
---
 nixos/modules/services/web-apps/stash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..8c4535a99986 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -514,7 +514,7 @@ in
               install -d ${cfg.settings.generated}
               if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
-                  password=$(< ${cfg.passwordFile}) \
+                  password=${optionalString (cfg.passwordFile != null) "$(< ${cfg.passwordFile})"} \
                   jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
                   sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
                   ${lib.getExe pkgs.yq-go} '
