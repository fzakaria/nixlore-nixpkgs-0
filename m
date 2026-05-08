From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-replicate: 4.0.0 -> 4.1.0
Date: Fri, 08 May 2026 23:11:56 +0000
Message-ID: <518216.patch.20fa2df902ec@nixpkgs.nixlore.dev>
In-Reply-To: <518216@nixpkgs.nixlore.dev>
References: <518216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518216/commits/20fa2df902ecc5a63138dd43ee7a468104f51110
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alunduil/zfs-replicate/compare/v4.0.0...v4.1.0

Changelog:
https://github.com/alunduil/zfs-replicate/blob/v4.1.0/CHANGELOG.md
---
 pkgs/by-name/zf/zfs-replicate/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
index 132a668bf229..c0ee00252530 100644
--- a/pkgs/by-name/zf/zfs-replicate/package.nix
+++ b/pkgs/by-name/zf/zfs-replicate/package.nix
@@ -8,14 +8,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zfs_replicate";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "alunduil";
     repo = "zfs-replicate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VajMSoFZ4SQXpuF1Lo6S9IhxvspCfUwpNw5zg16uA3M=";
+    hash = "sha256-7UoFx2XtadsQqavR5BTwbylaDksWSRxy5o+2hCOzfBw=";
   };
 
   # For compression to work, both local and remote systems must have lz4 installed.
@@ -42,8 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ];
 
-  doCheck = true;
-
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: Expected SystemExit or FileNotFoundError
     "zfs_test/replicate_test/cli_test/main_test.py"
