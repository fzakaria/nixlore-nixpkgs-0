From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fetchYarnDeps: add proxy impure env vars
Date: Sat, 25 Apr 2026 20:25:17 +0000
Message-ID: <513452.patch.6cf7cec59715@nixpkgs.nixlore.dev>
In-Reply-To: <513452@nixpkgs.nixlore.dev>
References: <513452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513452/commits/6cf7cec597156cd6108b6e4c1ef7f6474d9b9f28
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 3977be820197..fd7d0630d9b1 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -142,7 +142,8 @@ in
               NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
             };
 
-            impureEnvVars = [ "NIX_MIRRORS_npm" ] ++ args.impureEnvVars or [ ];
+            impureEnvVars =
+              lib.fetchers.proxyImpureEnvVars ++ [ "NIX_MIRRORS_npm" ] ++ args.impureEnvVars or [ ];
 
             buildPhase = ''
               runHook preBuild
