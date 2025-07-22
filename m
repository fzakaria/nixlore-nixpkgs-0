From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hare: fix eval without enableCrossCompilation
Date: Tue, 22 Jul 2025 06:22:46 +0000
Message-ID: <427349.patch.91ff0b3c1baf@nixpkgs.nixlore.dev>
In-Reply-To: <427349@nixpkgs.nixlore.dev>
References: <427349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427349/commits/91ff0b3c1baf19254b3cd63f11e698b736cf9c9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a `a -> b` construct, when the first condition `a` doesn't apply, the
overall result will be `true` - but this immediately fired the `throw`
in these cases. Thus `enableCrossCompilation = false` resulted in
immediate eval errors.

This also fixes eval for CI on darwin, where the assert should not
trigger, but instead let `meta.badPlatforms` be evaluated. This then
throws an "unsupported system" error, which can be caught properly by
CI.

(cherry picked from commit bd06437b4d20ae8765a306042a279538a29cff2c)
---
 pkgs/by-name/ha/hare/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index 30472742a2a0..b79cd7b8e298 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -23,8 +23,7 @@ assert
     inherit (lib) intersectLists platforms concatStringsSep;
     workingPlatforms = intersectLists platforms.linux (with platforms; x86_64 ++ aarch64 ++ riscv64);
   in
-  (enableCrossCompilation -> !(isLinux && is64bit))
-  -> builtins.throw ''
+  lib.assertMsg (enableCrossCompilation -> isLinux && is64bit) ''
     The cross-compilation toolchains may only be enabled on the following platforms:
     ${concatStringsSep "\n" workingPlatforms}
   '';
