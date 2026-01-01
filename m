From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: update fetchPnpmDeps.fetcherVersion to 3
Date: Thu, 01 Jan 2026 19:55:29 +0000
Message-ID: <476005.patch.270d14329c0c@nixpkgs.nixlore.dev>
In-Reply-To: <476005@nixpkgs.nixlore.dev>
References: <476005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476005/commits/270d14329c0cdd564fb1478b88bb446b6ae39ebb
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This results in a much smaller pnpmDeps derivation, since the store's
contents are compressed into a tarball.
Therefore, the workaround for reducing the derivation size has been
removed, since it is now much smaller than the 4GB Hydra limit.
---
 pkgs/by-name/um/umami/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 41ca017fda94..f3eae890c435 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -95,18 +95,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       version
       src
       ;
-    # prevent downloading dependencies for windows
-    # which bloat derivation size and fail to build on hydra
-    # https://github.com/NixOS/nixpkgs/pull/467820#issuecomment-3624054271
-    pnpmInstallFlags = [
-      "--force=false"
-      "--os=linux"
-      "--os=darwin"
-      "--cpu=x64"
-      "--cpu=arm64"
-    ];
-    fetcherVersion = 2;
-    hash = "sha256-bqeJ0wzCtnuR6V67Qe1N9UcaHPLziuBhsn7eN8JVJbQ=";
+    fetcherVersion = 3;
+    hash = "sha256-GFN94oySPCZA5K13XR8f/tByuHS571ohlYTFqaVw/Ns=";
   };
 
   env.CYPRESS_INSTALL_BINARY = "0";
