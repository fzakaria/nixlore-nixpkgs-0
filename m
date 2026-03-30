From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: let configure auto-detect in-process agent support
Date: Mon, 30 Mar 2026 03:01:34 +0000
Message-ID: <504872.patch.ec566ebdc02f@nixpkgs.nixlore.dev>
In-Reply-To: <504872@nixpkgs.nixlore.dev>
References: <504872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504872/commits/ec566ebdc02f1859014ef3674869ccebeff5ac7e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop explicitly enabling --enable-inprocess-agent. GDB's configure
already defaults to disabling IPA on platforms without an
implementation (like RISC-V and LoongArch64), so forcing it on just
breaks the build there. Only pass --disable-inprocess-agent for
static builds, where it can never work.
---
 pkgs/by-name/gd/gdb/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index a18b5168e382..3bc18a548c1d 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -193,10 +193,8 @@ stdenv.mkDerivation (finalAttrs: {
     (withFeatureAs true "auto-load-safe-path" (builtins.concatStringsSep ":" safePaths))
     (withFeature enableDebuginfod "debuginfod")
     (enableFeature (!stdenv.hostPlatform.isMusl) "nls")
-    (enableFeature (
-      !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isLoongArch64
-    ) "inprocess-agent")
   ]
+  ++ optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"
   ++ optional (!hostCpuOnly) "--enable-targets=all"
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
   ++ optional (
