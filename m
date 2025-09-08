From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] k3s: use `finalAttrs` pattern
Date: Mon, 08 Sep 2025 19:40:33 +0000
Message-ID: <441287.patch.0d19347b6698@nixpkgs.nixlore.dev>
In-Reply-To: <441287@nixpkgs.nixlore.dev>
References: <441287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441287/commits/0d19347b669898d45297ca457d1f5f1066d79ac5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/k3s/builder.nix        | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index abfdec8bd290..2b2e6490ab23 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -328,7 +328,7 @@ let
     }).overrideAttrs
       overrideContainerdAttrs;
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "k3s";
   version = k3sVersion;
   pos = builtins.unsafeGetAttrPos "k3sVersion" attrs;
@@ -389,7 +389,7 @@ buildGoModule rec {
     gnused
   ];
 
-  buildInputs = k3sRuntimeDeps;
+  buildInputs = finalAttrs.k3sRuntimeDeps;
 
   nativeBuildInputs = [
     makeWrapper
@@ -439,14 +439,14 @@ buildGoModule rec {
     # wildcard to match the arm64 build too
     install -m 0755 dist/artifacts/k3s* -D $out/bin/k3s
     wrapProgram $out/bin/k3s \
-      --prefix PATH : ${lib.makeBinPath k3sRuntimeDeps} \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.k3sRuntimeDeps} \
       --prefix PATH : "$out/bin"
     ln -s $out/bin/k3s $out/bin/kubectl
     ln -s $out/bin/k3s $out/bin/crictl
     ln -s $out/bin/k3s $out/bin/ctr
     install -m 0755 ${k3sKillallSh} -D $out/bin/k3s-killall.sh
     wrapProgram $out/bin/k3s-killall.sh \
-      --prefix PATH : ${lib.makeBinPath (k3sRuntimeDeps ++ k3sKillallDeps)}
+      --prefix PATH : ${lib.makeBinPath (finalAttrs.k3sRuntimeDeps ++ finalAttrs.k3sKillallDeps)}
     runHook postInstall
   '';
 
@@ -464,13 +464,16 @@ buildGoModule rec {
     k3sRepo = k3sRepo;
     k3sRoot = k3sRoot;
     k3sBundle = k3sBundle;
-    mkTests =
-      version:
+    tests =
       let
-        k3s_version = "k3s_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
+        mkTests =
+          version:
+          let
+            k3s_version = "k3s_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
+          in
+          lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
       in
-      lib.mapAttrs (name: value: nixosTests.k3s.${name}.${k3s_version}) nixosTests.k3s;
-    tests = passthru.mkTests k3sVersion;
+      mkTests k3sVersion;
     updateScript = updateScript;
     imagesList = throw "k3s.imagesList was removed";
     airgapImages = throw "k3s.airgapImages was renamed to k3s.airgap-images";
@@ -481,4 +484,4 @@ buildGoModule rec {
   // (lib.mapAttrs (_: value: fetchurl value) imagesVersions);
 
   meta = baseMeta;
-}
+})
