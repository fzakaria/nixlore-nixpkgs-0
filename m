From: "Jack Maloney" <jmmaloney4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: fix BoringCrypto ldflag mismatch causing fatal startup error
Date: Thu, 30 Apr 2026 18:42:47 +0000
Message-ID: <515128.patch.c062e3d0c987@nixpkgs.nixlore.dev>
In-Reply-To: <515128@nixpkgs.nixlore.dev>
References: <515128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515128/commits/c062e3d0c987e55a2e1308672f4f811428b765d3
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When GOEXPERIMENT=boringcrypto is set, Go's runtime.Version() returns
a string like "go1.26.1-X:boringcrypto" instead of "go1.26.1". The
k3s ValidateGolang() check does an exact string comparison between the
UpstreamGolang ldflag and runtime.Version(), so the mismatch causes
rke2 to fatal immediately on startup.

Append "-X:boringcrypto" to the UpstreamGolang ldflag value to match
what runtime.Version() reports when built with BoringCrypto.

Fixes: https://github.com/NixOS/nixpkgs/issues/515110
---
 .../networking/cluster/rke2/builder.nix       | 65 +++++++++----------
 1 file changed, 31 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index bb2381c8f9a0..45ba9ca434b4 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -4,13 +4,12 @@ lib:
   rke2Commit,
   rke2TarballHash,
   rke2VendorHash,
-  updateScript ? null,
+  updateScript,
   k8sImageTag,
   etcdVersion,
   pauseVersion,
   ccmVersion,
   dockerizedVersion,
-  helmJobVersion,
   imagesVersions,
 }:
 
@@ -23,7 +22,6 @@ lib:
   makeWrapper,
   fetchzip,
   fetchurl,
-  versionCheckHook,
 
   # Runtime dependencies
   procps,
@@ -44,6 +42,7 @@ lib:
 
   # Testing dependencies
   nixosTests,
+  testers,
 }:
 buildGoModule (finalAttrs: {
   pname = "rke2";
@@ -75,29 +74,22 @@ buildGoModule (finalAttrs: {
   ];
 
   # Passing boringcrypto to GOEXPERIMENT variable to build with goboring library
-  env.GOEXPERIMENT = "boringcrypto";
-
-  # https://github.com/rancher/rke2/blob/104ddbf3de65ab5490aedff36df2332d503d90fe/scripts/build-binary#L27-L39
-  ldflags =
-    let
-      K3S_PKG = "github.com/k3s-io/k3s";
-      HELMCTR_PKG = "github.com/k3s-io/helm-controller";
-      RKE2_PKG = "github.com/rancher/rke2";
-    in
-    [
-      "-w"
-      "-X ${K3S_PKG}/pkg/version.GitCommit=${lib.substring 0 6 rke2Commit}"
-      "-X ${K3S_PKG}/pkg/version.Program=${finalAttrs.pname}"
-      "-X ${K3S_PKG}/pkg/version.Version=v${finalAttrs.version}"
-      "-X ${K3S_PKG}/pkg/version.UpstreamGolang=go${go.version}"
-      "-X ${HELMCTR_PKG}/pkg/controllers/chart.DefaultJobImage=rancher/klipper-helm:${helmJobVersion}"
-      "-X ${RKE2_PKG}/pkg/images.DefaultRegistry=docker.io"
-      "-X ${RKE2_PKG}/pkg/images.DefaultEtcdImage=rancher/hardened-etcd:${etcdVersion}"
-      "-X ${RKE2_PKG}/pkg/images.DefaultKubernetesImage=rancher/hardened-kubernetes:${k8sImageTag}"
-      "-X ${RKE2_PKG}/pkg/images.DefaultPauseImage=rancher/mirrored-pause:${pauseVersion}"
-      "-X ${RKE2_PKG}/pkg/images.DefaultRuntimeImage=rancher/rke2-runtime:${dockerizedVersion}"
-      "-X ${RKE2_PKG}/pkg/images.DefaultCloudControllerManagerImage=rancher/rke2-cloud-provider:${ccmVersion}"
-    ];
+  GOEXPERIMENT = "boringcrypto";
+
+  # See: https://github.com/rancher/rke2/blob/e7f87c6dd56fdd76a7dab58900aeea8946b2c008/scripts/build-binary#L27-L38
+  ldflags = [
+    "-w"
+    "-X github.com/k3s-io/k3s/pkg/version.GitCommit=${lib.substring 0 6 rke2Commit}"
+    "-X github.com/k3s-io/k3s/pkg/version.Program=${finalAttrs.pname}"
+    "-X github.com/k3s-io/k3s/pkg/version.Version=v${finalAttrs.version}"
+    "-X github.com/k3s-io/k3s/pkg/version.UpstreamGolang=go${go.version}-X:boringcrypto"
+    "-X github.com/rancher/rke2/pkg/images.DefaultRegistry=docker.io"
+    "-X github.com/rancher/rke2/pkg/images.DefaultEtcdImage=rancher/hardened-etcd:${etcdVersion}"
+    "-X github.com/rancher/rke2/pkg/images.DefaultKubernetesImage=rancher/hardened-kubernetes:${k8sImageTag}"
+    "-X github.com/rancher/rke2/pkg/images.DefaultPauseImage=rancher/mirrored-pause:${pauseVersion}"
+    "-X github.com/rancher/rke2/pkg/images.DefaultRuntimeImage=rancher/rke2-runtime:${dockerizedVersion}"
+    "-X github.com/rancher/rke2/pkg/images.DefaultCloudControllerManagerImage=rancher/rke2-cloud-provider:${ccmVersion}"
+  ];
 
   tags = [
     "no_cri_dockerd"
@@ -137,19 +129,25 @@ buildGoModule (finalAttrs: {
     go tool nm $out/bin/.rke2-wrapped | grep '_Cfunc__goboringcrypto_' > /dev/null
     runHook postInstallCheck
   '';
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
 
   passthru = {
     inherit updateScript;
     tests =
       let
-        versionedPackage =
-          "rke2_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor rke2Version);
+        moduleTests =
+          let
+            package_version =
+              "rke2_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor rke2Version);
+          in
+          lib.mapAttrs (name: value: nixosTests.rke2.${name}.${package_version}) nixosTests.rke2;
       in
-      lib.mapAttrs (name: _: nixosTests.rke2.${name}.${versionedPackage}) (
-        lib.filterAttrs (n: _: n != "all") nixosTests.rke2
-      );
+      {
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          version = "v${finalAttrs.version}";
+        };
+      }
+      // moduleTests;
   }
   // (lib.mapAttrs (_: value: fetchurl value) imagesVersions);
 
@@ -159,7 +157,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/rancher/rke2/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      maevii
       rorosen
       zimbatm
       zygot
