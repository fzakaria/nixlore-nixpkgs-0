From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] handy: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:15 +0000
Message-ID: <589506.patch.f75b746cb69a@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/f75b746cb69a775e01a90c82fc09818ecf16688e
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/ha/handy/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index e484ddddb869..679e3d479f87 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -258,7 +258,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       buildPhase = ''
         runHook preBuild
         export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-        bun install --linker=isolated --force --frozen-lockfile \
+        bun install --cpu="*" --os="*" --libc="*" --linker=isolated --force --frozen-lockfile \
           --ignore-scripts --no-progress
         bun --bun "$PWD/.nix/scripts/normalize-install.ts"
         runHook postBuild
@@ -273,14 +273,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash =
-        {
-          "x86_64-linux" = "sha256-2RCuoJpQeg3JN4JqlKvzO4KMz6n7rNXnsb9IyWt9law=";
-          "aarch64-linux" = "sha256-HY3VLb3jt6OwPe8Cai7udn9qb1U6XoSxM/cenALEykk=";
-          "aarch64-darwin" = "sha256-p1a02DsBfFzmwjq8GYaU4Z2IpbzLtkDOzLnrUk++KSw=";
-        }
-        .${stdenv.hostPlatform.system};
-
+      outputHash = "sha256-sFvJLixXU1ZP79C44sQnPlR7ff1c2RmcDENzSTWMWi4=";
       outputHashMode = "recursive";
     };
 
