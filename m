From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/61] darwin.bootstrap_cmds: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:00 +0000
Message-ID: <447364.patch.b68b26b3ba6e@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/b68b26b3ba6e3c0f6e9d2e54b11e6317a8880948
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/bootstrap_cmds/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix
index 0f5e1f77dd1a..ca416bc65934 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_12,
   bison,
   buildPackages,
   flex,
@@ -14,10 +13,7 @@
 
 let
   Libc = apple-sdk.sourceRelease "Libc";
-
-  # Older versions of xnu are missing required headers. The one for the 11.3 SDK doesn’t define a needed function
-  # that was added in 11.3. This version of xnu has everything that’s needed.
-  xnu = apple-sdk_12.sourceRelease "xnu";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "adv_cmds-deps-private-headers";
