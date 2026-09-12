From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <nixos-github@random.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] wusel: revert .so install mode to 0755
Date: Sat, 12 Sep 2026 04:36:07 +0000
Message-ID: <562467.patch.cf5dbe1fb3b6@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/cf5dbe1fb3b6056166f0bae46343ecf326d0aa6b
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously applied `Dm6445` sets the setuid and setgid bits (the
leading `6` in octal mode 6445 is setuid+setgid). NixOS mounts
`/nix/store` with `nosuid`, so `install` rejects the chmod with
"Operation not permitted" and the build fails:

  install: cannot change permissions of
    '/nix/store/...-wusel-0.5.0/lib/nautilus/extensions-4/
    libwusel-nautilus.so': Operation not permitted

The reviewer's intent ("no need for write") can't be satisfied
on `/nix/store` without those bits: any of `0555`, `0444`, `0644`
etc. that removes owner write would also require the executable
bit to be lost, breaking Nautilus's ability to mmap the .so on
some systems; any mode that keeps the executable bit while
removing owner write (`0555`) requires the same `nosuid`-safe
bits to be set, which is blocked.

Revert to the standard nixpkgs convention for shared libraries
`Dm755` (matches every comparable package — see
`pkgs/by-name/fm/fmodex/package.nix`, `pkgs/by-name/kr/kreya/`
and others).
---
 pkgs/by-name/wu/wusel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
index ec1c3f0f2d6c..86a62a2fd7e2 100644
--- a/pkgs/by-name/wu/wusel/package.nix
+++ b/pkgs/by-name/wu/wusel/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     # Native Nautilus extension (built by preInstall into the source dir)
-    install -Dm6445 integration/nautilus/libwusel-nautilus.so \
+    install -Dm755 integration/nautilus/libwusel-nautilus.so \
       $out/lib/nautilus/extensions-4/libwusel-nautilus.so
 
     # State emblems (cloud / cached / pinned / …) — into the cross-desktop
