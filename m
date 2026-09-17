From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: remove effective dead code from preConfigure
Date: Thu, 17 Sep 2026 20:00:38 +0000
Message-ID: <564323.patch.4dd3dea8be33@nixpkgs.nixlore.dev>
In-Reply-To: <564323@nixpkgs.nixlore.dev>
References: <564323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564323/commits/4dd3dea8be339df7ebb2602de386b35e62639039
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmake`'s setup hook adds -DCMAKE_INSTALL_PREFIX after preCheck.
Attempting to filter it out during preCheck has no effect.
---
 pkgs/by-name/in/intel-llvm/unwrapped.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 1278a29ac1d7..7fb87d5433c5 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -235,9 +235,6 @@ stdenv.mkDerivation (finalAttrs: {
     # so we just let bash handle it.
     # NOTE: We prepend, so that flags we set manually override what the build script does.
     eval "prependToVar cmakeFlags $flags"
-
-    # Remove the install prefix flag
-    cmakeFlags=(''${cmakeFlags[@]/-DCMAKE_INSTALL_PREFIX=$NIX_BUILD_TOP\/source\/build\/install})
   '';
 
   cmakeDir = "llvm";
