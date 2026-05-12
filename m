From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dotnet: build only source-build-reference-packages in fetch-deps
Date: Tue, 12 May 2026 12:26:05 +0000
Message-ID: <519403.patch.03ba7e99afed@nixpkgs.nixlore.dev>
In-Reply-To: <519403@nixpkgs.nixlore.dev>
References: <519403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519403/commits/03ba7e99afedfdf0f1f51d06fe8efa9f90b226f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all that's needed in practice to populate deps.json, and it's
much faster.

(cherry picked from commit b03c6ea7c0645184ba8dc5b3ee80752a27e029f7)
---
 .../compilers/dotnet/source/stage0.nix        | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/source/stage0.nix b/pkgs/development/compilers/dotnet/source/stage0.nix
index 58af9501a8b7..76cc50f977e9 100644
--- a/pkgs/development/compilers/dotnet/source/stage0.nix
+++ b/pkgs/development/compilers/dotnet/source/stage0.nix
@@ -135,8 +135,35 @@ let
                       -s \$prev -t elem -n NoWarn -v '$(NoWarn);NU1901' \
                       src/$proj/Directory.Build.props
                   done
+
+                  # disable all the after-build targets
+                  substituteInPlace build.proj \
+                    --replace-fail 'AfterTargets="Build"' "" \
+                    --replace-quiet '$(RepoProjectsDir)dotnet.proj' '$(RepoProjectsDir)$(RootRepo).proj'
+
+                  [[ ! -e eng/finish-source-only.proj ]] ||
+                    substituteInPlace eng/finish-source-only.proj \
+                      --replace-quiet 'AfterTargets="Build"' "" \
+                      --replace-quiet 'BeforeTargets="Build"' ""
+
+                  [[ ! -e eng/extract-sdk-archive.proj ]] ||
+                    substituteInPlace eng/extract-sdk-archive.proj \
+                      --replace-quiet 'BeforeTargets="AfterBuild"' "" \
+                      --replace-quiet 'BeforeTargets="Build"' ""
+
+                  [[ ! -e eng/PublishSourceBuild.props ]] ||
+                    substituteInPlace eng/PublishSourceBuild.props \
+                      --replace-fail 'AfterTargets="Publish"' "" \
+                      --replace-fail 'AfterTargets="DiscoverArtifacts"' ""
                 '';
-                buildFlags = [ "--online" ] ++ old.buildFlags;
+                buildFlags = [
+                  "--online"
+                ]
+                ++ old.buildFlags
+                ++ [
+                  "-p:RootRepo=source-build-reference-packages"
+                  "-p:SkipPrepareSdkArchive=true"
+                ];
                 prebuiltPackages = null;
               });
 
