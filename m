From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] llvmPackages_{18,19,20}.libllvm: reenable disabled test
Date: Tue, 29 Sep 2026 13:30:00 +0000
Message-ID: <568258.patch.9c847cd37c2c@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258/commits/9c847cd37c2c2fbf1e4298fe1c6f6bb9ea87055b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test works again after the patch in 26945241a1586b4f5218e7f35d06e80ca323d232 is applied.

(cherry picked from commit dca5964503eceb5695619b2ee84b94536e5028ee)
---
 .../development/compilers/llvm/common/llvm/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 222f7fb6e54d..b82840833426 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -304,16 +304,6 @@ stdenv.mkDerivation (
             substituteInPlace unittests/Support/VirtualFileSystemTest.cpp \
               --replace-fail "PhysicalFileSystemWorkingDirFailure" "DISABLED_PhysicalFileSystemWorkingDirFailure"
           ''
-        +
-          # Fails on macOS ≥ 26 due to the changed OS version scheme.
-          #
-          # This was fixed upstream in LLVM 21 with
-          # 88f041f3e05e26617856cc096d2e2864dfaa1c7b, but it’s too
-          # painful to backport all the way.
-          lib.optionalString (lib.versionOlder release_version "21") ''
-            substituteInPlace unittests/TargetParser/Host.cpp \
-              --replace-fail "getMacOSHostVersion" "DISABLED_getMacOSHostVersion"
-          ''
         +
           # This test fails with a `dysmutil` crash; have not yet dug into what's
           # going on here (TODO(@rrbutani)).
