From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pi-coding-agent: use explicit bun target mapping
Date: Mon, 31 Aug 2026 21:46:41 +0000
Message-ID: <558575.patch.2361edd68f34@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/2361edd68f3403acd35e7db95bd5a647bce10ab1
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 15abc4267bb8..30667b7122bc 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -61,12 +61,13 @@ buildNpmPackage (finalAttrs: {
 
     pushd packages/coding-agent
     bun build --compile --no-compile-autoload-bunfig --target=${
-      if stdenvNoCC.hostPlatform.isDarwin then
-        if stdenvNoCC.hostPlatform.isAarch64 then "bun-darwin-arm64" else "bun-darwin-x64"
-      else if stdenvNoCC.hostPlatform.isAarch64 then
-        "bun-linux-arm64"
-      else
-        "bun-linux-x64-baseline"
+      {
+        aarch64-darwin = "bun-darwin-arm64";
+        aarch64-linux = "bun-linux-arm64";
+        x86_64-linux = "bun-linux-x64-baseline";
+      }
+      .${stdenvNoCC.hostPlatform.system}
+        or (throw "Unsupported system for pi-coding-agent bun target: ${stdenvNoCC.hostPlatform.system}")
     } \
       ./dist/bun/cli.js ./src/utils/image-resize-worker.ts \
       --outfile $TMPDIR/pi
