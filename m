From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.backendStdenv: use override instead of extendDerivation
Date: Tue, 09 Dec 2025 04:40:42 +0000
Message-ID: <469180.patch.f8237d8f5167@nixpkgs.nixlore.dev>
In-Reply-To: <469180@nixpkgs.nixlore.dev>
References: <469180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469180/commits/f8237d8f5167f98af8600e43683c72de315b078b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 197444bf015a9a9a6b65a123cbb80bf4a524009d)
---
 pkgs/development/cuda-modules/backendStdenv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix
index c7b0dbd549a5..762e0901f88b 100644
--- a/pkgs/development/cuda-modules/backendStdenv/default.nix
+++ b/pkgs/development/cuda-modules/backendStdenv/default.nix
@@ -30,7 +30,6 @@ let
     ;
   inherit (lib)
     assertMsg
-    extendDerivation
     filter
     findFirst
     flip
@@ -265,7 +264,8 @@ let
       stdenvAdapters.useLibsFrom stdenv maybeHostStdenv;
 in
 # TODO: Consider testing whether we in fact use the newer libstdc++
-# NOTE: The assertion message we get from `extendDerivation` is not at all helpful. Instead, we use assertMsg.
 assert assertMsg (failedAssertionsString == "")
   "${mkVersionedName "cudaPackages" cudaMajorMinorVersion}.backendStdenv has failed assertions:${failedAssertionsString}";
-extendDerivation true passthruExtra backendStdenv
+backendStdenv.override (prevArgs: {
+  extraAttrs = prevArgs.extraAttrs or { } // passthruExtra;
+})
