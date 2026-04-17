From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/luksroot: remove aes_generic
Date: Fri, 17 Apr 2026 15:59:46 +0000
Message-ID: <510953.patch.8604201e05eb@nixpkgs.nixlore.dev>
In-Reply-To: <510953@nixpkgs.nixlore.dev>
References: <510953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510953/commits/8604201e05eb257febd197088cda017d5710ab35
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With kernel versions at 7.0 or greater, `aes_generic` no longer exists
and is now just called `aes`. The `aes` module alias has existed since
at least 5.10 (the oldest kernel currently in nixpkgs), so is sufficient
to load `aes_generic` on older kernels.

(cherry picked from commit ae8b3f7d554dba6ea1dabb93f1531159f2cfb174)
---
 nixos/modules/system/boot/luksroot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index e925a1e7d2d0..3f5bd56539a0 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -635,7 +635,6 @@ in
       type = types.listOf types.str;
       default = [
         "aes"
-        "aes_generic"
         "blowfish"
         "twofish"
         "serpent"
