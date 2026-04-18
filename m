From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] nuget-package-hook: add helper to create .nupkg.metadata
Date: Sat, 18 Apr 2026 16:21:58 +0000
Message-ID: <511181.patch.8ffac7d9e317@nixpkgs.nixlore.dev>
In-Reply-To: <511181@nixpkgs.nixlore.dev>
References: <511181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511181/commits/8ffac7d9e317d9982fab85f4e5b1eeb5bad54918
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds an empty contentHash to the metadata, which is required
to fix a parsing error on sdk 11+.

(cherry picked from commit bfc94a6c9e64bffc75e3d936413209c42b3b7923)
---
 pkgs/build-support/dotnet/fetch-nupkg/default.nix       | 2 +-
 pkgs/development/compilers/dotnet/nuget-package-hook.sh | 9 ++++++++-
 pkgs/development/compilers/dotnet/source/packages.nix   | 2 +-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index 90bc6f842280..1cfe67e31cea 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -65,7 +65,7 @@ lib.makeOverridable (
         dir=$out/share/nuget/packages/${lib.toLower pname}/${lib.toLower version}
         mkdir -p $dir
         cp -r . $dir
-        echo {} > "$dir"/.nupkg.metadata
+        createNupkgMetadata "$dir"
 
         runHook postInstall
       '';
diff --git a/pkgs/development/compilers/dotnet/nuget-package-hook.sh b/pkgs/development/compilers/dotnet/nuget-package-hook.sh
index 145080350b6c..d409a49360ca 100644
--- a/pkgs/development/compilers/dotnet/nuget-package-hook.sh
+++ b/pkgs/development/compilers/dotnet/nuget-package-hook.sh
@@ -1,5 +1,12 @@
 # shellcheck shell=bash disable=SC2154
 
+createNupkgMetadata() {
+  # since sdk 11, contentHash is required to avoid:
+  # NuGet.targets(198,5): error : Error parsing nupkg metadata file [...]/.nupkg.metadata : \
+  # JSON deserialization for type 'NuGet.Packaging.NupkgMetadataFile' was missing required properties including: 'contentHash'.
+  echo '{ "contentHash": "" }' > "$1"/.nupkg.metadata
+}
+
 unpackNupkg() {
     local -r nupkg="$1" unpacked="$2"
     local nuspec nuspec_l
@@ -14,7 +21,7 @@ unpackNupkg() {
         mv "$nuspec" "$nuspec".tmp
         mv "$nuspec".tmp "$nuspec_l"
     fi
-    echo {} > .nupkg.metadata
+    createNupkgMetadata .
     cd - >/dev/null
 }
 
diff --git a/pkgs/development/compilers/dotnet/source/packages.nix b/pkgs/development/compilers/dotnet/source/packages.nix
index be0b7751e28a..e777e8b17809 100644
--- a/pkgs/development/compilers/dotnet/source/packages.nix
+++ b/pkgs/development/compilers/dotnet/source/packages.nix
@@ -77,7 +77,7 @@ let
           for dir in tools runtimes/*/native; do
             [[ ! -d "$dir" ]] || chmod -R +x "$dir"
           done
-          echo {} > .nupkg.metadata
+          createNupkgMetadata .
         )
 
         popd
