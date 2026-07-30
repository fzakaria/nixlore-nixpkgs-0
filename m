From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchYarnDeps: set impureEnvVars
Date: Thu, 30 Jul 2026 21:12:36 +0000
Message-ID: <547541.patch.419f473848c0@nixpkgs.nixlore.dev>
In-Reply-To: <547541@nixpkgs.nixlore.dev>
References: <547541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547541/commits/419f473848c01ae307906b4deb637186ba8e8961
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar fix as https://github.com/NixOS/nixpkgs/pull/379841, but for
FODs using fetchYarnDeps.

(cherry picked from commit b3ee76e2a1cf378a3497e0e16ee5e9dc3ac3acdc)
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 9bce7d2f628d..0e258fbf5530 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -137,6 +137,8 @@ in
               cacert
             ];
 
+            impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
             env = {
               GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
               NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
