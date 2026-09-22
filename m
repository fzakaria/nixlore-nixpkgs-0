From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] swiftPackages.fetchSwiftPMDeps: delegate to `prefetch-swiftpm-deps`
Date: Tue, 22 Sep 2026 02:26:09 +0000
Message-ID: <565702.patch.928f13c3eaaf@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/928f13c3eaaf3190f6e2086e33d98a3e63d03fe6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fe/fetchSwiftPMDeps/package.nix   | 40 ++-----------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
index 945f7dea168e..3a6301fa0203 100644
--- a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
+++ b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
@@ -4,7 +4,7 @@
   cacert,
   jq,
   nix,
-  nix-prefetch-git,
+  prefetch-swiftpm-deps,
   runCommand,
   stdenvNoCC,
 }:
@@ -36,49 +36,15 @@ let
       nativeBuildInputs = [
         cacert
         jq
-        nix-prefetch-git
+        prefetch-swiftpm-deps
       ]
       ++ nativeBuildInputs;
 
       buildPhase = ''
         runHook preBuild
 
-        resolved=$PWD/Package.resolved
-        stagingResolved=$out/Package.resolved
-
         mkdir -p "$out"
-
-        # Convert version 1 to version 2 because its pins `schema` differs.
-        # Version 3 has the same pins schema, so it is already compatible.
-        if [ "$(jq --raw-output '.version' < "$resolved")" = "1" ]; then
-          jq '
-             {
-                 pins: [
-                     .object.pins[] | {
-                         identity: .package,
-                         kind: "remoteSourceControl",
-                         location: .repositoryURL,
-                         state: .state
-                     }
-                 ],
-                 version: 2
-             }
-          ' < "$resolved" > "$stagingResolved"
-        else
-          cp "$resolved" "$stagingResolved"
-        fi
-
-        if [ -n "$(jq --raw-output '.pins[] | select(.kind != "remoteSourceControl")' < "$stagingResolved")" ]; then
-          echo "Only Git-based dependencies are supported by fetchSwiftPMDeps"
-          exit 1
-        fi
-
-        jq --raw-output0 '.pins[] | select(.kind == "remoteSourceControl")' < "$stagingResolved" | while IFS= read -d "" pin; do
-          url=$(jq --raw-output '.location' <<< "$pin")
-          name=$(basename "$url" .git)
-          rev=$(jq --raw-output '.state.revision' <<< "$pin")
-          nix-prefetch-git --builder --quiet --fetch-submodules --url "$url" --rev "$rev" --out "$out/Packages/$name"
-        done
+        prefetch-swiftpm-deps Package.resolved "$out"
 
         runHook postBuild
       '';
