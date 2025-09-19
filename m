From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages_custom: Default allowImportFromDerivation to false
Date: Fri, 19 Sep 2025 07:42:39 +0000
Message-ID: <444250.patch.abf2b9d1dad4@nixpkgs.nixlore.dev>
In-Reply-To: <444250@nixpkgs.nixlore.dev>
References: <444250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444250/commits/abf2b9d1dad4baf8b097ee6a64331ae36151f1d8
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #434608, we no longer need to use allowImportFromDerivation if
configfile is a path, which does not require IFD to read. Default it to
false.
---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d64f7f282c8e..b84c20d1a1b4 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -819,7 +819,7 @@ in
       src,
       modDirVersion ? lib.versions.pad 3 version,
       configfile,
-      allowImportFromDerivation ? true,
+      allowImportFromDerivation ? false,
     }:
     recurseIntoAttrs (
       packagesFor (manualConfig {
