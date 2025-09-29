From: "lapin" <philippewlelievre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix dotnet 10 vmr build
Date: Mon, 29 Sep 2025 17:02:25 +0000
Message-ID: <447238.patch.aecaf29c588c@nixpkgs.nixlore.dev>
In-Reply-To: <447238@nixpkgs.nixlore.dev>
References: <447238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447238/commits/aecaf29c588ceecfe7a56657177f5c0933c3a73d
X-GitHub-Login: Lap1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/vmr.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index d9fea00ac495..c3bcb72c13f6 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -367,6 +367,30 @@ stdenv.mkDerivation rec {
       cp -Tr ${bootstrapSdk}/share/dotnet .dotnet
       chmod -R +w .dotnet
 
+      ${lib.optionalString (lib.versionAtLeast version "10") ''
+        # seed Microsoft.Build.NoTargets so MSBuild can resolve it during prep
+        if [[ ! -d ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets" ]]; then
+          shopt -s nullglob
+          for packDir in .dotnet/packs/Microsoft.Build.NoTargets.*; do
+            if [[ -d "$packDir/Sdk" ]]; then
+              mkdir -p ".dotnet/sdk/$sdk_version/Sdks"
+              cp -R "$packDir/Sdk" ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets"
+              break
+            fi
+          done
+          shopt -u nullglob
+        fi
+
+        if [[ ! -d ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets" ]] \
+           && [[ -d "${bootstrapSdk.artifacts}" ]]; then
+          no_targets_pkg=$(find "${bootstrapSdk.artifacts}" -maxdepth 6 -type f -name 'Microsoft.Build.NoTargets*.nupkg' -print -quit)
+          if [[ -n "$no_targets_pkg" ]]; then
+            mkdir -p ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets"
+            unzip -qo "$no_targets_pkg" -d ".dotnet/sdk/$sdk_version/Sdks/Microsoft.Build.NoTargets"
+          fi
+        fi
+      ''}
+
       export HOME=$(mktemp -d)
     ''
     + lib.optionalString (lib.versionAtLeast version "10") ''
