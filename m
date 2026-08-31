From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pi-coding-agent: fix bun target for aarch64 and darwin
Date: Mon, 31 Aug 2026 21:46:40 +0000
Message-ID: <558575.patch.132f29491cb5@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/132f29491cb5fb12c45cc31d5231ddff14bef1e5
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoded --target=bun-linux-x64-baseline fails on aarch64-linux
and aarch64-darwin (see nixpkgs-review #558575). Use conditional
target based on stdenvNoCC.hostPlatform:

  x86_64-linux  -> bun-linux-x64-baseline
  aarch64-linux -> bun-linux-arm64
  aarch64-darwin-> bun-darwin-arm64
  x86_64-darwin -> bun-darwin-x64 (kept for 25.11, 26.11 drops it)

Fixes aarch64-linux and aarch64-darwin builds while keeping
x86_64-linux baseline (no AVX2) for closure compatibility.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 938c2d3c0bb5..15abc4267bb8 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -60,7 +60,14 @@ buildNpmPackage (finalAttrs: {
     npm run build:offline
 
     pushd packages/coding-agent
-    bun build --compile --no-compile-autoload-bunfig --target=bun-linux-x64-baseline \
+    bun build --compile --no-compile-autoload-bunfig --target=${
+      if stdenvNoCC.hostPlatform.isDarwin then
+        if stdenvNoCC.hostPlatform.isAarch64 then "bun-darwin-arm64" else "bun-darwin-x64"
+      else if stdenvNoCC.hostPlatform.isAarch64 then
+        "bun-linux-arm64"
+      else
+        "bun-linux-x64-baseline"
+    } \
       ./dist/bun/cli.js ./src/utils/image-resize-worker.ts \
       --outfile $TMPDIR/pi
     popd
