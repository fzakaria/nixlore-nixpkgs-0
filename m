From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] openblas: avoid rebuilds on non-aarch64 temporarily
Date: Tue, 07 Apr 2026 03:45:29 +0000
Message-ID: <507470.patch.9a5be924c454@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/9a5be924c4547d730544f153544e0f96f45fcd14
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch only affects "arm64" at a glance, and the rebuilds are high:
> Rebuild: linux 17590, darwin 11238
---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 9330dffca184..a645c4a068e0 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -195,6 +195,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/OpenMathLib/OpenBLAS/commit/7086a1b075ca317e12cfe79d40a32ad342a30496.patch";
       hash = "sha256-pA3HK2f2MJr/+h/uale7edIYk/KH194EscYFcsujPXY=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # Backport https://github.com/OpenMathLib/OpenBLAS/pull/5710
     # Work around miscompilation of the ARM64 non-SVE DDOT kernel
     (fetchpatch {
