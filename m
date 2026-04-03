From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] stash: accept string paths for secret options
Date: Fri, 03 Apr 2026 16:53:32 +0000
Message-ID: <506343.patch.b6f4d45c4d07@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/b6f4d45c4d073cd3057e40208819c0e493edeb4f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`types.path` accepts strings such as `"/run/secrets/stash"`, but
`lib.isPath` is false for strings. Thus the setup script read
`.output.path` from a string and evaluation failed. Select on
`builtins.isAttrs` in a shared `secretPath` helper.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz
---
 nixos/modules/services/web-apps/stash.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 01fb29916f33..09bee513fc04 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -429,6 +429,9 @@ let
       types.path
       contractSecretsType
     ];
+
+  # A secret option holds either a plain path or a file secrets contract.
+  secretPath = secret: if builtins.isAttrs secret then secret.output.path else secret;
 in
 {
   meta = {
@@ -588,15 +591,9 @@ in
               install -d ${cfg.settings.generated}
               if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
-                  password=$(< ${
-                    if lib.isPath cfg.passwordFile then cfg.passwordFile else cfg.passwordFile.output.path
-                  }) \
-                  jwtSecretKeyFile=$(< ${
-                    if lib.isPath cfg.jwtSecretKey then cfg.jwtSecretKey else cfg.jwtSecretKey.output.path
-                  }) \
-                  sessionStoreKeyFile=$(< ${
-                    if lib.isPath cfg.sessionStoreKey then cfg.sessionStoreKey else cfg.sessionStoreKey.output.path
-                  }) \
+                  password=$(< ${secretPath cfg.passwordFile}) \
+                  jwtSecretKeyFile=$(< ${secretPath cfg.jwtSecretKey}) \
+                  sessionStoreKeyFile=$(< ${secretPath cfg.sessionStoreKey}) \
                   ${lib.getExe pkgs.yq-go} '
                     .jwt_secret_key = strenv(jwtSecretKeyFile) |
                     .session_store_key = strenv(sessionStoreKeyFile) |
