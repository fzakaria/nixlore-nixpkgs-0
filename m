From: "lapin" <philippewlelievre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add missing package
Date: Mon, 29 Sep 2025 17:02:26 +0000
Message-ID: <447238.patch.4143546e8671@nixpkgs.nixlore.dev>
In-Reply-To: <447238@nixpkgs.nixlore.dev>
References: <447238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447238/commits/4143546e86710e642606c982d5531ecb89084a50
X-GitHub-Login: Lap1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/10/bootstrap-sdk.nix     | 11 +++++----
 pkgs/development/compilers/dotnet/vmr.nix     | 24 -------------------
 2 files changed, 6 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix
index 22086441392e..d714c653d30e 100644
--- a/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix
+++ b/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix
@@ -4,9 +4,7 @@
   buildNetSdk,
   fetchNupkg,
 }:
-
 # v10.0 (go-live)
-
 let
   commonPackages = [
     (fetchNupkg {
@@ -34,6 +32,11 @@ let
       version = "10.0.0-rc.1.25451.107";
       hash = "sha512-XisyrroZsOir2prziGawVqx8sVAFvyamu5W5ordZYYuHIr/yeLlC6xDCgZ1CMhHE00ElUyc34ChHl6gUgQdCeg==";
     })
+    (fetchNupkg {
+      pname = "Microsoft.Build.NoTargets";
+      version = "3.7.0";
+      hash = "sha512-5qdJsWhJBNGg6NGg2jqU8BqkSzaPvA5i7rWtYWoIVy4UluXgHwvC2Y0U2CGlZ1TjO82t4cQgtK/7Qeob4b+5Dw==";
+    })
   ];
 
   hostPackages = {
@@ -455,9 +458,7 @@ let
       })
     ];
   };
-
-in
-rec {
+in rec {
   release_10_0 = "10.0.0-rc.1";
 
   aspnetcore_10_0 = buildAspNetCore {
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index c3bcb72c13f6..d9fea00ac495 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -367,30 +367,6 @@ stdenv.mkDerivation rec {
       cp -Tr ${bootstrapSdk}/share/dotnet .dotnet
       chmod -R +w .dotnet
 
-      ${lib.optionalString (lib.versionAtLeast version "10") ''
-        # seed Microsoft.Build.NoTargets so MSBuild can resolve it during prep
-        if [[ ! -d ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets" ]]; then
-          shopt -s nullglob
-          for packDir in .dotnet/packs/Microsoft.Build.NoTargets.*; do
-            if [[ -d "$packDir/Sdk" ]]; then
-              mkdir -p ".dotnet/sdk/$sdk_version/Sdks"
-              cp -R "$packDir/Sdk" ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets"
-              break
-            fi
-          done
-          shopt -u nullglob
-        fi
-
-        if [[ ! -d ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets" ]] \
-           && [[ -d "${bootstrapSdk.artifacts}" ]]; then
-          no_targets_pkg=$(find "${bootstrapSdk.artifacts}" -maxdepth 6 -type f -name 'Microsoft.Build.NoTargets*.nupkg' -print -quit)
-          if [[ -n "$no_targets_pkg" ]]; then
-            mkdir -p ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets"
-            unzip -qo "$no_targets_pkg" -d ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets"
-          fi
-        fi
-      ''}
-
       export HOME=$(mktemp -d)
     ''
     + lib.optionalString (lib.versionAtLeast version "10") ''
