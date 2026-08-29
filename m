From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vanillatd: remove overrideable CMAKE_BUILD_TYPE
Date: Sat, 29 Aug 2026 22:12:38 +0000
Message-ID: <557836.patch.8a2fe053236c@nixpkgs.nixlore.dev>
In-Reply-To: <557836@nixpkgs.nixlore.dev>
References: <557836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557836/commits/8a2fe053236cc2e9eadebb13420e57f3e6d035d5
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To change CMAKE_BUILD_TYPE, use overrideAttrs to override
`cmakeBuildType`.

Part-of: #427019
---
 pkgs/by-name/va/vanillatd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index ed43dbe8617d..2f8a0e406d94 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -25,7 +25,6 @@
   rsync,
 
   appName ? "vanillatd",
-  CMAKE_BUILD_TYPE ? "RelWithDebInfo", # "Choose the type of build, recommended options are: Debug Release RelWithDebInfo"
 }:
 assert lib.assertOneOf "appName" appName [
   "vanillatd"
@@ -69,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_VANILLARA" (appName == "vanillara"))
     (lib.cmakeBool "BUILD_REMASTERTD" (appName == "remastertd"))
     (lib.cmakeBool "BUILD_REMASTERRA" (appName == "remasterra"))
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" CMAKE_BUILD_TYPE)
   ];
 
   # TODO: Fix this from the upstream
