From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: Debloat
Date: Sun, 18 Oct 2026 18:33:40 +0000
Message-ID: <575701.patch.fb2ab5cffd1d@nixpkgs.nixlore.dev>
In-Reply-To: <575701@nixpkgs.nixlore.dev>
References: <575701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575701/commits/fb2ab5cffd1d4928e9407c1035098b6e5fbc17fe
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't need mono, and if we do the changes with `projectFile`, it
stops installing its unit tests to the output. `projectFile` change
saves 142mb from debloating its own output, 2nd saves ~370mb of closure size
by removing the mono dependency. Tested and it seems to work fine.
---
 pkgs/by-name/sl/slskd/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index 72669fd43f53..96573bc4bfef 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -5,7 +5,6 @@
   dotnetCorePackages,
   fetchFromGitHub,
   fetchNpmDeps,
-  mono,
   nodejs_24,
   slskd,
   testers,
@@ -33,8 +32,6 @@ buildDotnetModule rec {
     npmHooks.npmConfigHook
   ];
 
-  runtimeDeps = [ mono ];
-
   npmRoot = "src/web";
   npmDeps = fetchNpmDeps {
     name = "${pname}-${version}-npm-deps";
@@ -43,8 +40,9 @@ buildDotnetModule rec {
     hash = "sha256-LtzJQ2x3VBdiAwYl8canAhRNmNk9SPP9LKFkYSDy9bM=";
   };
 
-  projectFile = "slskd.sln";
+  projectFile = "src/slskd/slskd.csproj";
   nugetDeps = ./deps.json;
+  executables = [ "slskd" ];
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
