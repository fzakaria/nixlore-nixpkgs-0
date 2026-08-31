From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pi-coding-agent: use host bun target so the build stays offline
Date: Mon, 31 Aug 2026 21:46:43 +0000
Message-ID: <558575.patch.e79a3c26bd67@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/e79a3c26bd67c8f23f753dbe0f34c0defaff03ce
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A non-host --target makes `bun build --compile` download the standalone runtime tarball from the npm registry, which fails with DNSResolveFailed in the sandbox.
The default host target reuses the build-time bun binary instead, so no network access is needed.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 510654fe75c4..fbfe2c94dbe1 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -60,15 +60,7 @@ buildNpmPackage (finalAttrs: {
     npm run build:offline
 
     pushd packages/coding-agent
-    bun build --compile --no-compile-autoload-bunfig --target=${
-      {
-        aarch64-darwin = "bun-darwin-arm64";
-        aarch64-linux = "bun-linux-arm64";
-        x86_64-linux = "bun-linux-x64-baseline";
-      }
-      .${stdenvNoCC.hostPlatform.system}
-        or (throw "Unsupported system for pi-coding-agent bun target: ${stdenvNoCC.hostPlatform.system}")
-    } \
+    bun build --compile --no-compile-autoload-bunfig \
       ./dist/bun/cli.js ./src/utils/image-resize-worker.ts \
       --outfile $TMPDIR/pi
     popd
