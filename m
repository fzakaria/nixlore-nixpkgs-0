From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/40] helmfile: move to by-name
Date: Thu, 21 Aug 2025 16:51:14 +0000
Message-ID: <435614.patch.2237ea17e8a3@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/2237ea17e8a3538ea83051254b1563a812b8e4f7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helmfile/default.nix   | 63 -------------------
 pkgs/by-name/he/helmfile/package.nix          | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/helmfile/default.nix
 create mode 100644 pkgs/by-name/he/helmfile/package.nix

diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
deleted file mode 100644
index 5a32dcfd9f29..000000000000
--- a/pkgs/applications/networking/cluster/helmfile/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  makeWrapper,
-  pluginsDir ? null,
-}:
-
-buildGoModule rec {
-  pname = "helmfile";
-  version = "1.1.4";
-
-  src = fetchFromGitHub {
-    owner = "helmfile";
-    repo = "helmfile";
-    rev = "v${version}";
-    hash = "sha256-q0PIvTsl5wbzSNyrJbN6y8nB7yJB3NO2RAvWKr8hmNU=";
-  };
-
-  vendorHash = "sha256-frwwqVmkiWtA6eg4rcd/KbG5CiEoF+rRO66/6WMxawI=";
-
-  proxyVendor = true; # darwin/linux hash mismatch
-
-  doCheck = false;
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X go.szostok.io/version.version=v${version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ] ++ lib.optional (pluginsDir != null) makeWrapper;
-
-  postInstall =
-    lib.optionalString (pluginsDir != null) ''
-      wrapProgram $out/bin/helmfile \
-        --set HELM_PLUGINS "${pluginsDir}"
-    ''
-    + ''
-      installShellCompletion --cmd helmfile \
-        --bash <($out/bin/helmfile completion bash) \
-        --fish <($out/bin/helmfile completion fish) \
-        --zsh <($out/bin/helmfile completion zsh)
-    '';
-
-  meta = {
-    description = "Declarative spec for deploying Helm charts";
-    mainProgram = "helmfile";
-    longDescription = ''
-      Declaratively deploy your Kubernetes manifests, Kustomize configs,
-      and charts as Helm releases in one shot.
-    '';
-    homepage = "https://helmfile.readthedocs.io/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      pneumaticat
-      yurrriq
-    ];
-  };
-}
diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
new file mode 100644
index 000000000000..5a32dcfd9f29
--- /dev/null
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  pluginsDir ? null,
+}:
+
+buildGoModule rec {
+  pname = "helmfile";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "helmfile";
+    repo = "helmfile";
+    rev = "v${version}";
+    hash = "sha256-q0PIvTsl5wbzSNyrJbN6y8nB7yJB3NO2RAvWKr8hmNU=";
+  };
+
+  vendorHash = "sha256-frwwqVmkiWtA6eg4rcd/KbG5CiEoF+rRO66/6WMxawI=";
+
+  proxyVendor = true; # darwin/linux hash mismatch
+
+  doCheck = false;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X go.szostok.io/version.version=v${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optional (pluginsDir != null) makeWrapper;
+
+  postInstall =
+    lib.optionalString (pluginsDir != null) ''
+      wrapProgram $out/bin/helmfile \
+        --set HELM_PLUGINS "${pluginsDir}"
+    ''
+    + ''
+      installShellCompletion --cmd helmfile \
+        --bash <($out/bin/helmfile completion bash) \
+        --fish <($out/bin/helmfile completion fish) \
+        --zsh <($out/bin/helmfile completion zsh)
+    '';
+
+  meta = {
+    description = "Declarative spec for deploying Helm charts";
+    mainProgram = "helmfile";
+    longDescription = ''
+      Declaratively deploy your Kubernetes manifests, Kustomize configs,
+      and charts as Helm releases in one shot.
+    '';
+    homepage = "https://helmfile.readthedocs.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pneumaticat
+      yurrriq
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 556b25890efd..26999dd5ecb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15371,9 +15371,7 @@ with pkgs;
     buildGoModule = buildGo123Module;
   };
 
-  helmfile = callPackage ../applications/networking/cluster/helmfile { };
-
-  helmfile-wrapped = callPackage ../applications/networking/cluster/helmfile {
+  helmfile-wrapped = helmfile.override {
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
 
