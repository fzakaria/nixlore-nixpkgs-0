From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] deno: de-vendor lcms2
Date: Sat, 25 Jul 2026 15:10:45 +0000
Message-ID: <545634.patch.758cb24c4c37@nixpkgs.nixlore.dev>
In-Reply-To: <545634@nixpkgs.nixlore.dev>
References: <545634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545634/commits/758cb24c4c37a88bf19aa2fa627e08a0f9a7c3eb
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 64b6ca5a23a6..5a8a92767de4 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -15,6 +15,7 @@
   sqlite,
   pkg-config,
   zstd,
+  lcms2,
   lld,
   writableTmpDirAsHomeHook,
 
@@ -110,6 +111,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
   # de-vendor zstd
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
+  # de-vendor lcms2
+  env.LCMS2_LIB_DIR = lib.makeLibraryPath [ lcms2 ];
 
   # Don't run checks on hydra as they've been observed to be flakey for us and
   # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
