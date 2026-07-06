From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] curl: allow runtimeShellPackage to be referenced by curl.dev
Date: Mon, 06 Jul 2026 11:55:14 +0000
Message-ID: <538950.patch.75aff326a9f3@nixpkgs.nixlore.dev>
In-Reply-To: <538950@nixpkgs.nixlore.dev>
References: <538950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538950/commits/75aff326a9f3e4f9eaaa22656cf2e2b5373e8895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/535878#issuecomment-4815172957

`patchShebangsAuto` uses `--build` by default for dev outputs, which
includes `$dev/bin/curl-config` in this package.

(cherry picked from commit 135034ac717fd02a478c869bd355f41cb36e5adf)
---
 pkgs/by-name/cu/curlMinimal/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 5873126fd9d5..13376cdab89a 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -264,7 +264,8 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString isCross ''
     patchShebangs --update --host "''${!outputBin}/bin"
   '';
-  disallowedReferences = lib.optional isCross buildPackages.runtimeShellPackage;
+  outputChecks.bin.disallowedReferences = lib.optional isCross buildPackages.runtimeShellPackage;
+  outputChecks.out.disallowedReferences = lib.optional isCross buildPackages.runtimeShellPackage;
   buildInputs = lib.optional isCross runtimeShellPackage;
 
   passthru =
