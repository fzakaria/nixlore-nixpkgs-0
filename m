From: "Torkel Lyng" <torkel.lyng@nhn.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-provider-kind: 0.10.0 -> 0.11.1
Date: Fri, 11 Sep 2026 09:09:31 +0000
Message-ID: <562219.patch.1c1165dea8cf@nixpkgs.nixlore.dev>
In-Reply-To: <562219@nixpkgs.nixlore.dev>
References: <562219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562219/commits/1c1165dea8cfa8d8d91bad6de9f3b67148014cea
X-GitHub-Login: tlyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kubernetes-sigs/cloud-provider-kind/releases/tag/v0.11.1

Also inject the version via ldflags, matching upstream's goreleaser
config, so that `cloud-provider-kind version` reports the version
instead of an empty string. Add versionCheckHook to verify this at
build time.
---
 pkgs/by-name/cl/cloud-provider-kind/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-provider-kind/package.nix b/pkgs/by-name/cl/cloud-provider-kind/package.nix
index b9236fdd4563..e77dc21ebf4f 100644
--- a/pkgs/by-name/cl/cloud-provider-kind/package.nix
+++ b/pkgs/by-name/cl/cloud-provider-kind/package.nix
@@ -4,23 +4,34 @@
   fetchFromGitHub,
   gitUpdater,
   stdenv,
+  versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "cloud-provider-kind";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "cloud-provider-kind";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cepXHW5L7aqo6L1rtjvH35aMxv7CcB0Ii8Ci0FXcw5k=";
+    hash = "sha256-CHO9TeZxE8HEzQA7ezdn7AexO14jXyf2lwRm+mY7VLE=";
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  vendorHash = "sha256-kFcAY78xPGiRQ8a3mAdnO2OylrLi6JTtp0YCsc6jXvo=";
+  vendorHash = "sha256-ZqCfe4Iu0Q76DxKNMi8AXPLNAJn6iywgmXIN2F0QyZI=";
 
   checkFlags = lib.optional stdenv.hostPlatform.isDarwin "-skip=^Test_firstSuccessfulProbe$";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X sigs.k8s.io/cloud-provider-kind/cmd.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
   meta = {
     description = "Load Balancer implementation for Kubernetes-in-Docker";
     homepage = "https://github.com/kubernetes-sigs/cloud-provider-kind";
