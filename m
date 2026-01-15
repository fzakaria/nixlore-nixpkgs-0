From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Thu, 15 Jan 2026 08:02:43 +0000
Message-ID: <480282.patch.b42f3bc5493c@nixpkgs.nixlore.dev>
In-Reply-To: <480282@nixpkgs.nixlore.dev>
References: <480282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480282/commits/b42f3bc5493c25cd5f5c12500a8637ade4ee13ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34398d3276777a5a71e2310af6a25fb77e34abcf)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 4 ++++
 pkgs/development/tools/pnpm/default.nix             | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index c55b9091b622..f5dda516ded0 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -141,6 +141,10 @@ in
               jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
             done
 
+            # This folder contains symlinks to /build/source which we don't need
+            # since https://github.com/pnpm/pnpm/releases/tag/v10.27.0
+            rm -rf $storePath/{v3,v10}/projects
+
             # Ensure consistent permissions
             # NOTE: For reasons not yet fully understood, pnpm might create files with
             # inconsistent permissions, for example inside the ubuntu-24.04
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 8cfaf39ab9da..7c108f91c9e3 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -15,8 +15,8 @@ let
       hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
     };
     "10" = {
-      version = "10.26.1";
-      hash = "sha256-6ObkmRKPaAT1ySIjzR8uP2JVcQLAxuJUzJm7KqIpu/k=";
+      version = "10.28.0";
+      hash = "sha256-mwsE5ueZRVZpF/hBG7b2X9Lz4VkEJpBOhQDhrMSzNWE=";
     };
   };
 
