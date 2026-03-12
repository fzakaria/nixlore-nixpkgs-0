From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnetCorePackages.androidWorkload_10_0: format with nixfmt
Date: Thu, 12 Mar 2026 13:55:24 +0000
Message-ID: <499272.patch.3e5893508c40@nixpkgs.nixlore.dev>
In-Reply-To: <499272@nixpkgs.nixlore.dev>
References: <499272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499272/commits/3e5893508c40897128d63ddc372d91f799f5c209
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/android-workload.nix     | 75 +++++++++----------
 1 file changed, 36 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/android-workload.nix b/pkgs/development/compilers/dotnet/android-workload.nix
index 5efa4f3fb93e..d706d08eb433 100644
--- a/pkgs/development/compilers/dotnet/android-workload.nix
+++ b/pkgs/development/compilers/dotnet/android-workload.nix
@@ -338,51 +338,48 @@ stdenvNoCC.mkDerivation {
     zlib
   ];
 
-  installPhase =
-    ''
-      runHook preInstall
+  installPhase = ''
+    runHook preInstall
 
-      mkdir -p "$out/share/dotnet/packs"
-      mkdir -p "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}"
-      cp ${androidManifest} "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}/WorkloadManifest.json"
-      cp ${androidManifestTargets} "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}/WorkloadManifest.targets"
-      cp ${androidWorkloadDependencies} "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}/WorkloadDependencies.json"
-      mkdir -p "$out/share/dotnet/sdk-manifests/${featureBand}/workloadsets/${workloadSetVersion}"
-      cp ${workloadSet} "$out/share/dotnet/sdk-manifests/${featureBand}/workloadsets/${workloadSetVersion}/microsoft.net.workloads.workloadset.json"
+    mkdir -p "$out/share/dotnet/packs"
+    mkdir -p "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}"
+    cp ${androidManifest} "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}/WorkloadManifest.json"
+    cp ${androidManifestTargets} "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}/WorkloadManifest.targets"
+    cp ${androidWorkloadDependencies} "$out/share/dotnet/sdk-manifests/${featureBand}/microsoft.net.sdk.android/${androidManifestVersion}/WorkloadDependencies.json"
+    mkdir -p "$out/share/dotnet/sdk-manifests/${featureBand}/workloadsets/${workloadSetVersion}"
+    cp ${workloadSet} "$out/share/dotnet/sdk-manifests/${featureBand}/workloadsets/${workloadSetVersion}/microsoft.net.workloads.workloadset.json"
 
-      mkdir -p "$out/share/dotnet/metadata/workloads/${featureBand}/InstalledWorkloads"
-      : > "$out/share/dotnet/metadata/workloads/${featureBand}/InstalledWorkloads/android"
-      mkdir -p "$out/share/dotnet/metadata/workloads/X64/${featureBand}/InstallState"
-      cp ${installState} "$out/share/dotnet/metadata/workloads/X64/${featureBand}/InstallState/default.json"
+    mkdir -p "$out/share/dotnet/metadata/workloads/${featureBand}/InstalledWorkloads"
+    : > "$out/share/dotnet/metadata/workloads/${featureBand}/InstalledWorkloads/android"
+    mkdir -p "$out/share/dotnet/metadata/workloads/X64/${featureBand}/InstallState"
+    cp ${installState} "$out/share/dotnet/metadata/workloads/X64/${featureBand}/InstallState/default.json"
 
-      mkdir -p "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.sdk.android/${androidManifestVersion}/${featureBand}"
-      : > "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.sdk.android/${androidManifestVersion}/${featureBand}/${featureBand}"
+    mkdir -p "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.sdk.android/${androidManifestVersion}/${featureBand}"
+    : > "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.sdk.android/${androidManifestVersion}/${featureBand}/${featureBand}"
 
-      mkdir -p "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.workload.mono.toolchain.current/${workloadSetVersion}/${featureBand}"
-      : > "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.workload.mono.toolchain.current/${workloadSetVersion}/${featureBand}/${featureBand}"
+    mkdir -p "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.workload.mono.toolchain.current/${workloadSetVersion}/${featureBand}"
+    : > "$out/share/dotnet/metadata/workloads/InstalledManifests/v1/microsoft.net.workload.mono.toolchain.current/${workloadSetVersion}/${featureBand}/${featureBand}"
 
-      mkdir -p "$out/share/dotnet/metadata/workloads/InstalledWorkloadSets/v1/${workloadSetVersion}/${featureBand}"
-      : > "$out/share/dotnet/metadata/workloads/InstalledWorkloadSets/v1/${workloadSetVersion}/${featureBand}/${featureBand}"
-    ''
-    + lib.concatMapStrings (
-      spec: ''
-        packDir="$out/share/dotnet/packs/${spec.resolvedId}/${spec.version}"
-        mkdir -p "$packDir"
-        unzip -qq ${spec.src} -d "$packDir"
-        rm -f "$packDir/.signature.p7s"
-        if [ -d "$packDir/tools" ]; then
-          find "$packDir/tools" -type f -exec chmod +x {} +
-        fi
+    mkdir -p "$out/share/dotnet/metadata/workloads/InstalledWorkloadSets/v1/${workloadSetVersion}/${featureBand}"
+    : > "$out/share/dotnet/metadata/workloads/InstalledWorkloadSets/v1/${workloadSetVersion}/${featureBand}/${featureBand}"
+  ''
+  + lib.concatMapStrings (spec: ''
+            packDir="$out/share/dotnet/packs/${spec.resolvedId}/${spec.version}"
+            mkdir -p "$packDir"
+            unzip -qq ${spec.src} -d "$packDir"
+            rm -f "$packDir/.signature.p7s"
+            if [ -d "$packDir/tools" ]; then
+              find "$packDir/tools" -type f -exec chmod +x {} +
+            fi
 
-        mkdir -p "$out/share/dotnet/metadata/workloads/InstalledPacks/v1/${spec.resolvedId}/${spec.version}"
-        cat > "$out/share/dotnet/metadata/workloads/InstalledPacks/v1/${spec.resolvedId}/${spec.version}/${featureBand}" <<EOF
-{"Id":"${spec.logicalId}","Version":"${spec.version}","Kind":${toString spec.kind},"ResolvedPackageId":"${spec.resolvedId}","Path":"$packDir","IsStillPacked":true}
-EOF
-      ''
-    ) packs
-    + ''
-      runHook postInstall
-    '';
+            mkdir -p "$out/share/dotnet/metadata/workloads/InstalledPacks/v1/${spec.resolvedId}/${spec.version}"
+            cat > "$out/share/dotnet/metadata/workloads/InstalledPacks/v1/${spec.resolvedId}/${spec.version}/${featureBand}" <<EOF
+    {"Id":"${spec.logicalId}","Version":"${spec.version}","Kind":${toString spec.kind},"ResolvedPackageId":"${spec.resolvedId}","Path":"$packDir","IsStillPacked":true}
+    EOF
+  '') packs
+  + ''
+    runHook postInstall
+  '';
 
   postFixup = ''
     addAutoPatchelfSearchPath "$out/share/dotnet/packs/Microsoft.Android.Sdk.Linux/${androidManifestVersion}/tools/Linux/binutils/lib"
