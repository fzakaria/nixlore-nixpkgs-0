From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mac-fdisk: fix ppc64 patch for glibc 2.44
Date: Sat, 14 Nov 2026 16:08:57 +0000
Message-ID: <588253.patch.8141841a0b27@nixpkgs.nixlore.dev>
In-Reply-To: <588253@nixpkgs.nixlore.dev>
References: <588253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588253/commits/8141841a0b2748ce87e6d3bd44b2670d527a44d8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream MR: https://git.adelielinux.org/adelie/packages/-/merge_requests/907
---
 pkgs/by-name/ma/mac-fdisk/mac-fdisk-0.1_p16-ppc64.patch | 4 ++--
 pkgs/by-name/ma/mac-fdisk/package.nix                   | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mac-fdisk/mac-fdisk-0.1_p16-ppc64.patch b/pkgs/by-name/ma/mac-fdisk/mac-fdisk-0.1_p16-ppc64.patch
index 616adc5b811f..288d9b5346ea 100644
--- a/pkgs/by-name/ma/mac-fdisk/mac-fdisk-0.1_p16-ppc64.patch
+++ b/pkgs/by-name/ma/mac-fdisk/mac-fdisk-0.1_p16-ppc64.patch
@@ -214,9 +214,9 @@
 +/*typedef unsigned int __u32;*/
 +typedef unsigned int u32;
 +
-+typedef __signed__ long __s64;
++/*typedef __signed__ long __s64;*/
 +typedef signed long s64;
-+typedef unsigned long __u64;
++/*typedef unsigned long __u64;*/
 +typedef unsigned long u64;
 +
 +typedef struct {
diff --git a/pkgs/by-name/ma/mac-fdisk/package.nix b/pkgs/by-name/ma/mac-fdisk/package.nix
index 0268553e7edb..9086f31dee04 100644
--- a/pkgs/by-name/ma/mac-fdisk/package.nix
+++ b/pkgs/by-name/ma/mac-fdisk/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   };
 
   patches = [
-    # patches from https://git.adelielinux.org/adelie/packages/-/tree/current/user/mac-fdisk
+    # patches from https://git.adelielinux.org/adelie/packages/-/tree/current/user/mac-fdisk, fetchers get rejected with HTTP 429
     # Debian's changeset, extracted into a patch
     ./mac-fdisk-0.1-debian.patch
     # Include a lot more headers and remove a bunch of braindead __linux__ checks
@@ -23,6 +23,7 @@ stdenv.mkDerivation {
     # Add support for more architectures
     ./mac-fdisk-0.1-more-arches.patch
     # From p16 (source?), adjusts some types & fixes PPC64 support
+    # includes changes for glibc 2.44 compat: https://git.adelielinux.org/adelie/packages/-/merge_requests/907
     ./mac-fdisk-0.1_p16-ppc64.patch
     # From p16 (source?), makes some inlines static
     ./mac-fdisk-0.1_p16-proper-inline.patch
