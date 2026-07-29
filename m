From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchYarnDeps: set impureEnvVars
Date: Wed, 29 Jul 2026 16:22:35 +0000
Message-ID: <547137.patch.b3ee76e2a1cf@nixpkgs.nixlore.dev>
In-Reply-To: <547137@nixpkgs.nixlore.dev>
References: <547137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547137/commits/b3ee76e2a1cf378a3497e0e16ee5e9dc3ac3acdc
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar fix as https://github.com/NixOS/nixpkgs/pull/379841, but for
FODs using fetchYarnDeps.
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 19b7eeaee7a5..e0c790e1c874 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -136,6 +136,8 @@ in
               cacert
             ];
 
+            impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
             env = {
               GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
               NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
