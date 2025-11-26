From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] marksman: use finalAttrs
Date: Wed, 26 Nov 2025 05:30:24 +0000
Message-ID: <465158.patch.3feab2165666@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158/commits/3feab2165666cedf4d856a2454a6505de9ec3067
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marksman/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index 9c6f0869351b..f6376129e81d 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -7,19 +7,23 @@
   testers,
 }:
 
-buildDotnetModule rec {
+let
   pname = "marksman";
+  dotnet-sdk = dotnetCorePackages.sdk_9_0_1xx-bin;
+in
+buildDotnetModule (finalAttrs: {
+  inherit pname dotnet-sdk;
   version = "2025-11-30";
 
   src = fetchFromGitHub {
     owner = "artempyanykh";
     repo = "marksman";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-rEGMh4QsxTe35psbflYGgjjDDf0TzvItkx/ARE8ZC1E=";
   };
 
   projectFile = "Marksman/Marksman.fsproj";
-  dotnetBuildFlags = [ "-p:VersionString=${version}" ];
+  dotnetBuildFlags = [ "-p:VersionString=${finalAttrs.version}" ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -28,7 +32,6 @@ buildDotnetModule rec {
 
   nugetDeps = ./deps.json;
 
-  dotnet-sdk = dotnetCorePackages.sdk_9_0_1xx-bin;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
   postInstall = ''
@@ -60,6 +63,6 @@ buildDotnetModule rec {
       plusgut
     ];
     platforms = dotnet-sdk.meta.platforms;
-    mainProgram = "marksman";
+    mainProgram = pname;
   };
-}
+})
