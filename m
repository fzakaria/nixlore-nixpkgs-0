From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velero: 1.18.4 -> 1.19.0
Date: Thu, 03 Dec 2026 23:29:14 +0000
Message-ID: <597257.patch.11c8ebea1706@nixpkgs.nixlore.dev>
In-Reply-To: <597257@nixpkgs.nixlore.dev>
References: <597257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597257/commits/11c8ebea1706a64e0024c4b6fcb228d8b1010e2c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Astra)
---
 doc/release-notes/rl-2705.section.md |  4 ++++
 pkgs/by-name/ve/velero/package.nix   | 15 +++++++--------
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b410880e104b..a67bea668ce1 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,10 @@
 
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
+- The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
+  If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
+  See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/ve/velero/package.nix b/pkgs/by-name/ve/velero/package.nix
index 231bfde7923d..572db2581559 100644
--- a/pkgs/by-name/ve/velero/package.nix
+++ b/pkgs/by-name/ve/velero/package.nix
@@ -10,31 +10,30 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "velero";
-  version = "1.18.4";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "velero-io";
     repo = "velero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ftFq6F6lHzHDHRFr5Z2t08rL8t8JhrgfedpE8GiYViY=";
+    hash = "sha256-K0maG1STL61ceVRGKTgpDOYNe2s8Ct2dWTk1CobZooo=";
   };
 
   ldflags = [
     "-s"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.Version=v${finalAttrs.version}"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.ImageRegistry=velero"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitTreeState=clean"
-    "-X github.com/vmware-tanzu/velero/pkg/buildinfo.GitSHA=none"
+    "-X github.com/velero-io/velero/pkg/buildinfo.Version=v${finalAttrs.version}"
+    "-X github.com/velero-io/velero/pkg/buildinfo.ImageRegistry=velero"
+    "-X github.com/velero-io/velero/pkg/buildinfo.GitTreeState=clean"
+    "-X github.com/velero-io/velero/pkg/buildinfo.GitSHA=none"
   ];
 
-  vendorHash = "sha256-mi/aiYUzyPpJIaN3XSlN+24fcpF1Lb2gtc7QBV4tyjY=";
+  vendorHash = "sha256-FhHYRbsOc4icID/JDXliVK+Df3dpdClA0YfcrGZK7oE=";
 
   # test/e2e and test/perf need a cluster. pkg/controller needs envtest.
   excludedPackages = [
     "issue-template-gen"
     "release-tools"
     "v1"
-    "velero-restic-restore-helper"
     "test/e2e"
     "test/perf"
     "pkg/controller"
