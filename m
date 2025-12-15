From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux: Make no-rebuilds
Date: Mon, 15 Dec 2025 19:48:07 +0000
Message-ID: <471118.patch.7259a16bcb3b@nixpkgs.nixlore.dev>
In-Reply-To: <471118@nixpkgs.nixlore.dev>
References: <471118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471118/commits/7259a16bcb3b8994031051a203846c861667e7f4
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 3a0f19da4ae6..c603ba0d04cc 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -44,6 +44,17 @@ in
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
+  excludeDrvArgNames = [
+    "allowImportFromDerivation"
+    "config"
+    "configfile"
+    "extraMakeFlags"
+    "extraMeta"
+    "kernelPatches"
+    "modDirVersion"
+    "randstructSeed"
+  ];
+
   extendDrvArgs =
     finalAttrs:
     {
