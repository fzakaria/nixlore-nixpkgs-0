From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix loongarch64-linux build
Date: Wed, 21 Jan 2026 11:19:40 +0000
Message-ID: <482248.patch.ff5730299dfd@nixpkgs.nixlore.dev>
In-Reply-To: <482248@nixpkgs.nixlore.dev>
References: <482248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482248/commits/ff5730299dfd3f7e2fc98c6d469845f8a3c0d4b4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdb/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 777e90734052..a9d78b415103 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -184,7 +184,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ optional (!hostCpuOnly) "--enable-targets=all"
   ++ [
-    (enableFeature (!stdenv.hostPlatform.isStatic) "inprocess-agent")
+    (enableFeature (
+      !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isLoongArch64
+    ) "inprocess-agent")
   ]
   # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
   ++ optional (
