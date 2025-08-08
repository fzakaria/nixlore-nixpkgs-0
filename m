From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: 2507.1 -> 2508.1
Date: Fri, 08 Aug 2025 04:45:04 +0000
Message-ID: <431921.patch.93bea48e4ca3@nixpkgs.nixlore.dev>
In-Reply-To: <431921@nixpkgs.nixlore.dev>
References: <431921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431921/commits/93bea48e4ca3b1652689624a392cc7d07e1aa829
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also avoids unnecessarily setting `CMAKE_BUILD_TYPE`
---
 pkgs/by-name/fe/fex/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index a311d2536f84..4e77947df224 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -15,14 +15,14 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "fex";
-  version = "2507.1";
+  version = "2508.1";
 
   src = fetchFromGitHub {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${finalAttrs.version}";
 
-    hash = "sha256-F6rMEPmw2UxWw+XWsUXrrUjvrDcIA1W+spkcq3tdUMI=";
+    hash = "sha256-yWUZF/Chgi9bd5gF9qU1jiiIvHOHBUw7tLWxyNUZy9g=";
 
     leaveDotGit = true;
     postFetch = ''
@@ -78,7 +78,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ]);
 
   cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
     (lib.cmakeFeature "USE_LINKER" "lld")
     (lib.cmakeBool "ENABLE_LTO" true)
     (lib.cmakeBool "ENABLE_ASSERTIONS" false)
