From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] podman-desktop: update fetcherVersion in pnpm.fetchDeps
Date: Sat, 21 Mar 2026 17:51:12 +0000
Message-ID: <502006.patch.27f45c5c13b5@nixpkgs.nixlore.dev>
In-Reply-To: <502006@nixpkgs.nixlore.dev>
References: <502006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502006/commits/27f45c5c13b5bd14d833c582a031aca23418e17d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash appears flaky when building on GitHub-hosted Linux runners.
As far as I see, applying the new fetcher introduced in 0eec779fcc1fcc027a0d37ed3b6cd251343c22a5
makes the result stable.

(cherry picked from commit 2a6f565c7a3c0fc614255bb8c036f8f3c264eabd)
---
 pkgs/by-name/po/podman-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 6e9280aec295..5a7956372e55 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
-    fetcherVersion = 1;
-    hash = "sha256-+TAO3L0dLZqzJ+S3kXQKkjVq7BSBBsdx3SgYNevxVfI=";
+    fetcherVersion = 2;
+    hash = "sha256-nBjAmXzjR0qGCM91UAonQKP0NG7+DXImueSbhbnMK/k=";
   };
 
   patches = [
