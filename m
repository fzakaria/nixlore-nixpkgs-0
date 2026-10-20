From: "Elliot" <hack00mind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tbox: fix arm64 Darwin build
Date: Tue, 20 Oct 2026 03:27:39 +0000
Message-ID: <576213.patch.472ddab7cef4@nixpkgs.nixlore.dev>
In-Reply-To: <576213@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213/commits/472ddab7cef49926a0db85fcbda302ef69830cb7
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Command Code 0.1.57 (DeepSeek V4.1 Flash)
---
 pkgs/by-name/tb/tbox/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tb/tbox/package.nix b/pkgs/by-name/tb/tbox/package.nix
index a402f05ca4b6..621342fd4448 100644
--- a/pkgs/by-name/tb/tbox/package.nix
+++ b/pkgs/by-name/tb/tbox/package.nix
@@ -15,6 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qrmlS2ympche4o0EquQWcy9+tP+WdqOhyRkN6SsSJLk=";
   };
 
+  # xmake's configure script probes every libc/POSIX function with -Werror and
+  # adds "-target <arch>-apple-macos<version>", while the Nix compiler wrapper
+  # adds "-mmacos-version-min".  The resulting -Woverriding-option warning makes
+  # every feature check fail, which stubs out the platform APIs and makes the
+  # libc string code fall back to 32-bit ARM assembly that does not assemble on
+  # arm64.
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-overriding-option";
+
   configureFlags = [
     "--hash=y"
     "--charset=y"
@@ -31,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Glib-like multi-platform c library";
     homepage = "https://tboox.top";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ wineee ];
   };
 })
