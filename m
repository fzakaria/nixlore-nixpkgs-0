From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wild-unwrapped: add `ld.wild` symlink
Date: Tue, 27 Jan 2026 04:59:13 +0000
Message-ID: <484281.patch.977e2e87612e@nixpkgs.nixlore.dev>
In-Reply-To: <484281@nixpkgs.nixlore.dev>
References: <484281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484281/commits/977e2e87612e64a74b99348b593a6bc5befe3810
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows using wild with `-fuse-ld=wild` in clang and rustc.
Upstream documents that this symlink is required for the flag to work.

Fixes #481471
---
 pkgs/by-name/wi/wild-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wi/wild-unwrapped/package.nix b/pkgs/by-name/wi/wild-unwrapped/package.nix
index acd36edcea45..00de6b3a9aa4 100644
--- a/pkgs/by-name/wi/wild-unwrapped/package.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/package.nix
@@ -33,6 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
+  postInstall = ''
+    ln -s wild $out/bin/ld.wild
+  '';
+
   doCheck = false; # Tests are ran in passthru tests
 
   doInstallCheck = true;
