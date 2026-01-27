From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: mark linux as broken
Date: Tue, 27 Jan 2026 07:32:04 +0000
Message-ID: <484305.patch.0c655bc019f0@nixpkgs.nixlore.dev>
In-Reply-To: <484305@nixpkgs.nixlore.dev>
References: <484305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484305/commits/0c655bc019f01670431a98817ce3d4efc818b7ec
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's best to mark swift broken for linux until the fix is ready and
merged. There is a current fix at
https://github.com/NixOS/nixpkgs/pull/485380

Please read more about the comment here:
https://github.com/NixOS/nixpkgs/issues/461474.
---
 pkgs/development/compilers/swift/compiler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 8c1437f80a28..5e537167d0b7 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -803,6 +803,7 @@ stdenv.mkDerivation {
     teams = [ lib.teams.swift ];
     license = lib.licenses.asl20;
     platforms = with lib.platforms; linux ++ darwin;
+    broken = stdenv.hostPlatform.isLinux; # For more info please see: https://github.com/NixOS/nixpkgs/issues/461474.
     # Swift doesn't support 32-bit Linux, unknown on other platforms.
     badPlatforms = lib.platforms.i686;
     timeout = 86400; # 24 hours.
