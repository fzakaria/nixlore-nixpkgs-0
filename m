From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] azure-functions-core-tools: change dotnet-runtime
Date: Sun, 27 Sep 2026 12:48:08 +0000
Message-ID: <567478.patch.ede45fc1ac4d@nixpkgs.nixlore.dev>
In-Reply-To: <567478@nixpkgs.nixlore.dev>
References: <567478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567478/commits/ede45fc1ac4da78d64984ac1d4640d95a1c58056
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of setting dotnet-runtime to the minimum required for running
the `func` CLI and relying on `useDotnetFromEnv`, we set `dotnet-runtime`
to the full SDK combination required to run both the `func` CLI and
any .NET function.

This makes it easier to use `func start` to run .NET functions without
having to setup a complicated devenv and install dotnet separately.
---
 pkgs/by-name/az/azure-functions-core-tools/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
index 5be69b6958c8..eb4fd56eb9d1 100644
--- a/pkgs/by-name/az/azure-functions-core-tools/package.nix
+++ b/pkgs/by-name/az/azure-functions-core-tools/package.nix
@@ -39,6 +39,7 @@ buildDotnetModule {
   dotnet-sdk = dotnetCorePackages.sdk_10_0 // {
     inherit
       (dotnetCorePackages.combinePackages [
+        dotnetCorePackages.sdk_10_0
         dotnetCorePackages.sdk_9_0
         dotnetCorePackages.sdk_8_0
       ])
@@ -46,10 +47,15 @@ buildDotnetModule {
       targetPackages
       ;
   };
+  dotnet-runtime = dotnetCorePackages.combinePackages [
+    dotnetCorePackages.sdk_10_0
+    dotnetCorePackages.sdk_9_0
+    dotnetCorePackages.sdk_8_0
+  ];
+
   nativeBuildInputs = [ go ];
 
   linkNuGetPackagesAndSources = true;
-  useDotnetFromEnv = true;
 
   postPatch = ''
     templates_path="./out/obj/Azure.Functions.Cli/templates-staging"
