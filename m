From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gccNGPackages: add GCC 16
Date: Fri, 28 Aug 2026 05:33:15 +0000
Message-ID: <557254.patch.f0e0d97d92c7@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254/commits/f0e0d97d92c74c327811832f3fd5dcc8f1a107e0
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same version and hash the monolithic set already packages, exposed as
`gccNGPackages_16`. The default stays at `default-gcc-version`, so nothing
switches over yet.

Every patch each component applies on 16 was checked by running `patch(1)`
over a pristine 16.2.0 tree, in list order, against the files `fetchpatch`
actually produces -- `git apply` is not a substitute, as it accepts context
that `patch` rejects.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/compilers/gcc/ng/default.nix | 1 +
 pkgs/top-level/all-packages.nix               | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/default.nix b/pkgs/development/compilers/gcc/ng/default.nix
index 4eb9ca23b9b5..735dba33c4e7 100644
--- a/pkgs/development/compilers/gcc/ng/default.nix
+++ b/pkgs/development/compilers/gcc/ng/default.nix
@@ -15,6 +15,7 @@
 let
   versions = {
     "15.3.0".officialRelease.sha256 = "sha256-+lnBvu+JlfJ8TXHB3yJ1hxiTFdPm+v8btDBuYbDFMOs=";
+    "16.2.0".officialRelease.sha256 = "sha256-5nOOKVl/czJwcxqpBgDzf/3ARQed/CfsfoGSzIEIXD4=";
   }
   // gccVersions;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..8d417d7a7970 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3227,10 +3227,12 @@ with pkgs;
       # NOTE: keep this with the "NG" label until we're ready to drop the monolithic GCC
       gccNGPackagesSet = recurseIntoAttrs (callPackages ../development/compilers/gcc/ng { });
       gccNGPackages_15 = gccNGPackagesSet."15";
+      gccNGPackages_16 = gccNGPackagesSet."16";
       gccNGPackages = gccNGPackagesSet.${toString default-gcc-version};
       mkGCCNGPackages = gccNGPackagesSet.mkPackage;
     })
     gccNGPackages_15
+    gccNGPackages_16
     gccNGPackages
     mkGCCNGPackages
     ;
