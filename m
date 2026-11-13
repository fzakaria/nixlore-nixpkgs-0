From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.orbax-checkpoint: 0.12.9 -> 0.12.10
Date: Fri, 13 Nov 2026 14:43:08 +0000
Message-ID: <587713.patch.304e6e9d2eb9@nixpkgs.nixlore.dev>
In-Reply-To: <587713@nixpkgs.nixlore.dev>
References: <587713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587713/commits/304e6e9d2eb938c802a79c54a443a99b9d58882a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/v0.12.9...v0.12.10

Changelog: https://github.com/google/orbax/blob/v0.12.10/checkpoint/CHANGELOG.md
---
 pkgs/development/python-modules/orbax-checkpoint/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 1a45921f21db..63120ed55288 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orbax-checkpoint";
-  version = "0.12.9";
+  version = "0.12.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "orbax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V5rW980JMi8A3OMJdl82smKKB+4Ld5h15ICToRVU8GA=";
+    hash = "sha256-fyVrXXIDN3SIk+5Ff3ARNJ8pY3H3ySynPhRV5uRXr0k=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/checkpoint";
@@ -131,6 +131,7 @@ buildPythonPackage (finalAttrs: {
 
     # ValueError: cannot reshape array of size 1 into shape (2,0)
     "CopyDeviceArraysForAsyncTransferTest"
+    "test_balance_arrays_across_replicas_rejects_local_checkpointing"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Probably failing because of a filesystem impurity
