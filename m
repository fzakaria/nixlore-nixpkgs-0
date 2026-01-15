From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix configure invocation on hostCpuOnly
Date: Thu, 15 Jan 2026 09:26:58 +0000
Message-ID: <480309.patch.40c9a9e0aa8c@nixpkgs.nixlore.dev>
In-Reply-To: <480309@nixpkgs.nixlore.dev>
References: <480309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480309/commits/40c9a9e0aa8c1b0a9c3fbe3f225aba3b9ac4bf6e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was abusing enableFeature to do "--enable-targets=all",
which is already icky, but it also resulted in "--disable-targets=all",
which is not a real option.
---
 pkgs/by-name/gd/gdb/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 8c2aa60df23b..777e90734052 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -181,7 +181,9 @@ stdenv.mkDerivation (finalAttrs: {
     (withFeatureAs true "auto-load-safe-path" (builtins.concatStringsSep ":" safePaths))
     (withFeature enableDebuginfod "debuginfod")
     (enableFeature (!stdenv.hostPlatform.isMusl) "nls")
-    (enableFeature (!hostCpuOnly) "targets=all")
+  ]
+  ++ optional (!hostCpuOnly) "--enable-targets=all"
+  ++ [
     (enableFeature (!stdenv.hostPlatform.isStatic) "inprocess-agent")
   ]
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
