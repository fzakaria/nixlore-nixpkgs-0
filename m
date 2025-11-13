From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runner: fix runner for other GitHub access token types
Date: Thu, 13 Nov 2025 14:35:18 +0000
Message-ID: <461267.patch.bcb873b0ca6b@nixpkgs.nixlore.dev>
In-Reply-To: <461267@nixpkgs.nixlore.dev>
References: <461267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461267/commits/bcb873b0ca6b3050a7b399caad7075ada9defb46
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub access tokens can be more than ghp_, see
https://github.blog/engineering/platform-security/behind-githubs-new-authentication-token-formats/

So match `^gh._` instead of `^ghp_*` (note that the existing * here is
also wrong, this is regex not glob, so I also fixed it).
---
 .../services/continuous-integration/github-runner/service.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index aaf8083dc5b9..1240ce2e8063 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -184,10 +184,10 @@
                           ${lib.optionalString cfg.ephemeral "--ephemeral"}
                           ${lib.optionalString cfg.noDefaultLabels "--no-default-labels"}
                         )
-                        # If the token file contains a PAT (i.e., it starts with "ghp_" or "github_pat_"), we have to use the --pat option,
+                        # If the token file contains a PAT (i.e., it starts with "gh<type>_" or "github_pat_"), we have to use the --pat option,
                         # if it is not a PAT, we assume it contains a registration token and use the --token option
                         token=$(<"${newConfigTokenPath}")
-                        if [[ "$token" =~ ^ghp_* ]] || [[ "$token" =~ ^github_pat_* ]]; then
+                        if [[ "$token" =~ ^gh._ ]] || [[ "$token" =~ ^github_pat_ ]]; then
                           args+=(--pat "$token")
                         else
                           args+=(--token "$token")
