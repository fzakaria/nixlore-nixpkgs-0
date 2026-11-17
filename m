From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] gitlab-duo: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:13 +0000
Message-ID: <589506.patch.06c76739b5ae@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/06c76739b5aecf99586c533eb65520daf119331e
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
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
