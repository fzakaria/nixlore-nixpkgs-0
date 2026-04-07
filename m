From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-user-chroot: move env variable into env for structuredAttrs
Date: Tue, 07 Apr 2026 12:41:23 +0000
Message-ID: <507592.patch.7e2d17960739@nixpkgs.nixlore.dev>
In-Reply-To: <507592@nixpkgs.nixlore.dev>
References: <507592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507592/commits/7e2d17960739b06cdf8ef9dfb131576de5637e86
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-user-chroot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-user-chroot/package.nix b/pkgs/by-name/ni/nix-user-chroot/package.nix
index 2c14c1d74971..c9d843f0f505 100644
--- a/pkgs/by-name/ni/nix-user-chroot/package.nix
+++ b/pkgs/by-name/ni/nix-user-chroot/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  NIX_USER_CHROOT_TEST_BUSYBOX = "${pkgsStatic.busybox}/bin/busybox";
+  env.NIX_USER_CHROOT_TEST_BUSYBOX = "${pkgsStatic.busybox}/bin/busybox";
   checkFlags = [
     "--skip=run_nix_install" # Test requires network
   ];
