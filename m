From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rke2: patch airgap core images import
Date: Sun, 25 Oct 2026 18:47:08 +0000
Message-ID: <578936.patch.b13fe0520b17@nixpkgs.nixlore.dev>
In-Reply-To: <578936@nixpkgs.nixlore.dev>
References: <578936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578936/commits/b13fe0520b17b9358697a76def506429cc7da1cf
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The import of RKE2 airgapped core images (i.e. core-mages, canal-images,
etc.) is broken since 12685fe637677cd4f2a51d3ba3eb1eab16a0bf53, most
notably through failing RKE2 tests. Importing regular image tarballs
still works, since they are imported via another mechanism.

This provides a patch to fix the image import. The images are found via
another go module, so the vendored `goModules` are patched instead of
RKE2 itself. Patching the modules allows to use the same patch for all
versions, which would not be possible when `go replace`-ing the module.
---
 .../networking/cluster/rke2/1_34/versions.nix |  2 +-
 .../networking/cluster/rke2/1_35/versions.nix |  2 +-
 .../networking/cluster/rke2/1_36/versions.nix |  2 +-
 .../networking/cluster/rke2/builder.nix       | 20 +++++++++++++++++++
 4 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
index 43600d4eee58..d57e7d4e644a 100644
--- a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
@@ -2,7 +2,7 @@
   rke2Version = "1.34.11+rke2r1";
   rke2Commit = "2506fee512985398ca0b50d875c3df73069763ce";
   rke2TarballHash = "sha256-jrXi8KZmq+yGSKaVUUsZ+mNKzV1cSTOLPkPFye+OdpI=";
-  rke2VendorHash = "sha256-AYsoVlykxpyIeVpuXpEY4uKJ3NyzRlOdOiJJl22m8VA=";
+  rke2VendorHash = "sha256-fCPjwaFDItSfa1By+eTZpeWhk/G3n7U8HJdPScs/PV8=";
   k8sImageTag = "v1.34.11-rke2r1-build20260821";
   etcdVersion = "v3.6.14-k3s1-build20260819";
   pauseVersion = "3.10.2";
diff --git a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
index 00318d81c296..cee113c735fd 100644
--- a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
@@ -2,7 +2,7 @@
   rke2Version = "1.35.8+rke2r1";
   rke2Commit = "0fec82ea2fa6c7b25b7a3fe3cd990fbecc07e1bb";
   rke2TarballHash = "sha256-WtdKeJ/AbUJaY+ovYZAEpDpWNXYFvJwkPf2V533cIn8=";
-  rke2VendorHash = "sha256-+OaVavHIG6Xx3bOBi90PXKI28dSQWtKHV8A+7EbbF7E=";
+  rke2VendorHash = "sha256-i7HCeHgiN9cFEEfjD6VtskuIg/yNkfHezplXrnWukNk=";
   k8sImageTag = "v1.35.8-rke2r1-build20260821";
   etcdVersion = "v3.6.14-k3s1-build20260819";
   pauseVersion = "3.10.2";
diff --git a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
index 262d36b6f9a3..1d1b4b46be70 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
@@ -2,7 +2,7 @@
   rke2Version = "1.36.4+rke2r1";
   rke2Commit = "7479a59cdd2c8ce0b8871699a24daa4b7c28cc64";
   rke2TarballHash = "sha256-VO7epe6yWZ1RMN/mhJ3ZkERigHW1gEcRw+K/kmtEpA4=";
-  rke2VendorHash = "sha256-QmMQieCBIZ0X0d/OkdznQPN/I8NH+mX7vjWaMWOfKjQ=";
+  rke2VendorHash = "sha256-Vhyj56qpuSQ5bf1vlbHxZzPxFYykrKfWSyPPaDKf2bs=";
   k8sImageTag = "v1.36.4-rke2r1-build20260821";
   etcdVersion = "v3.6.14-k3s1-build20260819";
   pauseVersion = "3.10.2";
diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 29b42d02e6b0..1ed6964d8f15 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -24,6 +24,7 @@ lib:
   fetchzip,
   fetchurl,
   versionCheckHook,
+  fetchpatch2,
 
   # Runtime dependencies
   procps,
@@ -57,6 +58,25 @@ buildGoModule (finalAttrs: {
 
   vendorHash = rke2VendorHash;
 
+  overrideModAttrs =
+    let
+      followSymlinksPatch = fetchpatch2 {
+        name = "find-image-follow-symlinks.patch";
+        url = "https://github.com/rorosen/wharfie/commit/a5deff0b2976625d904a084561c2ba43f3a4008a.diff";
+        hash = "sha256-zSN9cz+Tpp+rAOvvxlZPB2x1cxU8s1GNlLsUsOJ5V2Y=";
+      };
+    in
+    {
+      dontFixup = false;
+      fixupPhase = ''
+        runHook preFixup
+
+        patch --directory $out/github.com/rancher/wharfie -p1 < ${followSymlinksPatch}
+
+        runHook postFixup
+      '';
+    };
+
   nativeBuildInputs = [ makeWrapper ];
 
   # Important utilities used by the kubelet.
