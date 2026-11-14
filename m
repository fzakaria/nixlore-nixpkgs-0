From: "Karina" <kdchaires@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openonload: Fix build -Wno-error=unused-but-set-variable
Date: Sat, 14 Nov 2026 14:23:51 +0000
Message-ID: <588197.patch.0fbd5c1b1151@nixpkgs.nixlore.dev>
In-Reply-To: <588197@nixpkgs.nixlore.dev>
References: <588197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588197/commits/0fbd5c1b1151302515edb10c189c89b9e1f5300f
X-GitHub-Login: kdchaires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openonload/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
index 3808956a737c..e60e579438b9 100644
--- a/pkgs/by-name/op/openonload/package.nix
+++ b/pkgs/by-name/op/openonload/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   checkPhase = ''
     runHook preCheck
+    export NIX_CFLAGS_COMPILE+=" -Wno-error=unused-but-set-variable"
     # Build all tests in parallel, the script does it in sequence
     make -C "$(mmaketool --toppath)/build/$(mmaketool --userbuild)" -j$NIX_BUILD_CORES
     scripts/run_unit_tests.sh
