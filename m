From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] etlegacy-unwrapped: remove `preBuild`
Date: Wed, 17 Sep 2025 15:03:19 +0000
Message-ID: <443766.patch.4903a160965f@nixpkgs.nixlore.dev>
In-Reply-To: <443766@nixpkgs.nixlore.dev>
References: <443766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443766/commits/4903a160965f424708d6a6b86cc749631ceaded7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be used, I've been playing without any trouble without it so far.
---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index e4e79ddfc43b..bbe6bf7e13fb 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -74,14 +74,6 @@ stdenv.mkDerivation {
     zlib
   ];
 
-  preBuild = ''
-    # Required for build time to not be in 1980
-    export SOURCE_DATE_EPOCH=$(date +%s)
-    # This indicates the build was by a CI pipeline and prevents the resource
-    # files from being flagged as 'dirty' due to potentially being custom built.
-    export CI="true"
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "CROSS_COMPILE32" false)
     (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
