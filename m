From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] cgtcalc: enable tests on non-Darwin
Date: Sun, 30 Aug 2026 03:43:35 +0000
Message-ID: <557896.patch.ae64a01a39ce@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/ae64a01a39ceb06b140401ce8da1cce71f3d60dd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgtcalc/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index 89265525de1b..d90747cd9308 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -36,9 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # libIndexStore.so: cannot open shared object file: No such file or directory
-  # https://github.com/NixOS/nixpkgs/issues/379859
-  doCheck = false;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
