From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] crystal.buildCrystalPackage: fix {pre,post}InstallCheck skips
Date: Fri, 05 Jun 2026 18:43:03 +0000
Message-ID: <528533.patch.5178c2525f68@nixpkgs.nixlore.dev>
In-Reply-To: <528533@nixpkgs.nixlore.dev>
References: <528533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528533/commits/5178c2525f684739fbad64383eab4b6bc1f23324
X-GitHub-Login: 9128hotel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This then broke things like `versionCheckHook` and anything else that
injects itself into the `preInstallCheck` phase.
---
 pkgs/development/compilers/crystal/build-package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 180553895942..3ddc9423d52d 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -198,12 +198,16 @@ stdenv.mkDerivation (
 
     installCheckPhase =
       args.installCheckPhase or ''
+        runHook preInstallCheck
+
         for f in $out/bin/*; do
           if [[ $f == *.dwarf ]]; then
             continue
           fi
           $f --help > /dev/null
         done
+
+        runHook postInstallCheck
       '';
 
     meta = {
