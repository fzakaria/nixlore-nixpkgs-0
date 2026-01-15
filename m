From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: reorder flags
Date: Thu, 15 Jan 2026 10:03:43 +0000
Message-ID: <480316.patch.a68591801ce1@nixpkgs.nixlore.dev>
In-Reply-To: <480316@nixpkgs.nixlore.dev>
References: <480316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480316/commits/a68591801ce15b7a1bad950f0503d3ee3b35b9e6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds the normal version, so staging.
---
 pkgs/by-name/gd/gdb/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 777e90734052..bfb1f76270da 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -181,11 +181,9 @@ stdenv.mkDerivation (finalAttrs: {
     (withFeatureAs true "auto-load-safe-path" (builtins.concatStringsSep ":" safePaths))
     (withFeature enableDebuginfod "debuginfod")
     (enableFeature (!stdenv.hostPlatform.isMusl) "nls")
-  ]
-  ++ optional (!hostCpuOnly) "--enable-targets=all"
-  ++ [
     (enableFeature (!stdenv.hostPlatform.isStatic) "inprocess-agent")
   ]
+  ++ optional (!hostCpuOnly) "--enable-targets=all"
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
   ++ optional (
     stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
