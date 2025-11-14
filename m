From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] dotnet/update.nix: use new url for v10 artifacts
Date: Fri, 14 Nov 2025 20:30:55 +0000
Message-ID: <461696.patch.263ee6e1cb7e@nixpkgs.nixlore.dev>
In-Reply-To: <461696@nixpkgs.nixlore.dev>
References: <461696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461696/commits/263ee6e1cb7ee2e9cc2fe3f2b42f24f3c8a10c4b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d2d69c25b2e087e63091725c9463f9bf39f01bda)
---
 pkgs/development/compilers/dotnet/10/default.nix | 1 -
 pkgs/development/compilers/dotnet/update.nix     | 4 +++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10/default.nix b/pkgs/development/compilers/dotnet/10/default.nix
index 4ddfa0489237..6a62a896edca 100644
--- a/pkgs/development/compilers/dotnet/10/default.nix
+++ b/pkgs/development/compilers/dotnet/10/default.nix
@@ -6,7 +6,6 @@ callPackage ../dotnet.nix {
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
   bootstrapSdkFile = ./bootstrap-sdk.nix;
-  allowPrerelease = true;
   depsFile = ./deps.json;
   fallbackTargetPackages = dotnetCorePackages.sdk_10_0-bin.targetPackages;
 }
diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index d92fc987cbba..dfd6d147d918 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -138,7 +138,9 @@ writeScript "update-dotnet-vmr.sh" ''
           artifactVar=$(grep ^defaultArtifactsRid= prep-source-build.sh)
           eval "$artifactVar"
 
-          artifactsUrl=https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
+          artifactsUrl=https://builds.dotnet.microsoft.com/${
+            if lib.versionAtLeast channel "10" then "dotnet/source-build" else "source-built-artifacts/assets"
+          }/Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
       else
           artifactsUrl=$(xq -r '.Project.PropertyGroup |
               map(select(.PrivateSourceBuiltArtifactsUrl))
