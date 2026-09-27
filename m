From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] azure-functions-core-tools: remove go build input
Date: Sun, 27 Sep 2026 12:48:10 +0000
Message-ID: <567478.patch.e5f7464be6e8@nixpkgs.nixlore.dev>
In-Reply-To: <567478@nixpkgs.nixlore.dev>
References: <567478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567478/commits/e5f7464be6e840a9848c08af72b68a616571e652
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed since upstream changed to no longer require it for build.
See https://github.com/Azure/azure-functions-core-tools/commit/a4a801e039e67d72701c07206f4bbc0e983c11ed
---
 pkgs/by-name/az/azure-functions-core-tools/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
index 03ae3f777688..37a09221e188 100644
--- a/pkgs/by-name/az/azure-functions-core-tools/package.nix
+++ b/pkgs/by-name/az/azure-functions-core-tools/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  go,
   _experimental-update-script-combinators,
   nix-update-script,
   writeShellApplication,
@@ -53,8 +52,6 @@ buildDotnetModule {
     dotnetCorePackages.sdk_8_0
   ];
 
-  nativeBuildInputs = [ go ];
-
   linkNuGetPackagesAndSources = true;
 
   postPatch = ''
