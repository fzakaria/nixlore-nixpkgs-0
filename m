From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] uutils-util-linux: use workspace
Date: Wed, 18 Feb 2026 05:53:42 +0000
Message-ID: <491641.patch.0f16876052c8@nixpkgs.nixlore.dev>
In-Reply-To: <491641@nixpkgs.nixlore.dev>
References: <491641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491641/commits/0f16876052c8663da8961ff82cdf71281927c3ae
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-util-linux/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-util-linux/package.nix b/pkgs/by-name/uu/uutils-util-linux/package.nix
index 4b515a88ae39..27d154f86ccf 100644
--- a/pkgs/by-name/uu/uutils-util-linux/package.nix
+++ b/pkgs/by-name/uu/uutils-util-linux/package.nix
@@ -42,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export NIX_LDFLAGS="$NIX_LDFLAGS -lsmartcols -lmount"
   '';
 
+  cargoBuildFlags = [ "--workspace" ];
+
   checkFlags = [
     # Operation not supported
     "--skip=common::util::tests::test_compare_xattrs"
