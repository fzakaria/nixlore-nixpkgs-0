From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] recyclarr: disable concurrency when building
Date: Sun, 22 Feb 2026 21:41:30 +0000
Message-ID: <493140.patch.ce565c33865d@nixpkgs.nixlore.dev>
In-Reply-To: <493140@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140/commits/ce565c33865dca787290db8f899727a6771226b4
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dotnet defaults to parallel builds, this produces an occasional error message
(so far only reproduced on x86_64-linux) about `The process cannot access the file`.
With concurrency disabled by only using a single core to build, the error no longer appears.
---
 pkgs/by-name/re/recyclarr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index e612164461b4..80cb074bfe07 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -37,7 +37,10 @@ buildDotnetModule (finalAttrs: {
 
   doCheck = false;
 
-  dotnetBuildFlags = [ "-p:DisableGitVersionTask=true" ];
+  dotnetBuildFlags = [
+    "-p:DisableGitVersionTask=true"
+    "/m:1"
+  ];
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
