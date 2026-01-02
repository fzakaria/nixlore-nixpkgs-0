From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: update fetchPnpmDeps.fetcherVersion to 3
Date: Fri, 02 Jan 2026 09:31:48 +0000
Message-ID: <476185.patch.4cab4bc1b48e@nixpkgs.nixlore.dev>
In-Reply-To: <476185@nixpkgs.nixlore.dev>
References: <476185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476185/commits/4cab4bc1b48e7cdc23cf37dff7078bf88c24481e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This results in a much smaller pnpmDeps derivation, since the store's
contents are compressed into a tarball.
Therefore, the workaround for reducing the derivation size has been
removed, since it is now much smaller than the 4GB Hydra limit.

(cherry picked from commit 270d14329c0cdd564fb1478b88bb446b6ae39ebb)
---
 pkgs/by-name/um/umami/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 45ce1bcab642..3f638bbc4460 100644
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
