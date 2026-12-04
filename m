From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-duo: fix node_modules hash on darwin
Date: Fri, 04 Dec 2026 14:32:42 +0000
Message-ID: <597518.patch.721161cd16f3@nixpkgs.nixlore.dev>
In-Reply-To: <597518@nixpkgs.nixlore.dev>
References: <597518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597518/commits/721161cd16f35c3fd69a297defbd7a07c92a767f
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure `bun install` produces the same packages on all platforms.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/gi/gitlab-duo/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index 68505e9ab185..f8567a398b10 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -49,6 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       bun install \
         --cpu="*" \
         --os="*" \
+        --libc="*" \
         --frozen-lockfile \
         --ignore-scripts \
         --no-progress
@@ -68,7 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Required: keeping store paths out of the FOD output keeps the hash stable.
     dontFixup = true;
 
-    outputHash = "sha256-6ZKPnnAqfCcAwm29GOWGvk2QNOqPXf5F1sKyW0/bTgM=";
+    outputHash = "sha256-4hrmXZNKq/G9OVeWIuTLiDIw8Hf5G4LWTa+QNnQ3TfU=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
