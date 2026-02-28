From: "Marco Bulgarini" <marco.bulgarini@hivemq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubernetes-helmPlugins.helm-schema: rename to helm-schema-losisin
Date: Sat, 28 Feb 2026 16:35:09 +0000
Message-ID: <495252.patch.7f14d518d4c0@nixpkgs.nixlore.dev>
In-Reply-To: <495252@nixpkgs.nixlore.dev>
References: <495252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495252/commits/7f14d518d4c02c3c8d4217c339714c510c137052
X-GitHub-Login: blacksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marco Bulgarini <marco.bulgarini@hivemq.com>
---
 .../cluster/helm/plugins/default.nix          |  8 ++-
 .../helm/plugins/helm-schema-losisin.nix      | 65 +++++++++++++++++++
 .../cluster/helm/plugins/helm-schema.nix      | 65 -------------------
 3 files changed, 72 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-schema-losisin.nix
 delete mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix

diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index ebb1f42cedcf..1b99112f116b 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -1,5 +1,8 @@
 { callPackage }:
 
+let
+  helm-schema-losisin = callPackage ./helm-schema-losisin.nix { };
+in
 {
   helm-cm-push = callPackage ./helm-cm-push.nix { };
 
@@ -15,7 +18,10 @@
 
   helm-secrets = callPackage ./helm-secrets.nix { };
 
-  helm-schema = callPackage ./helm-schema.nix { };
+  inherit helm-schema-losisin;
+
+  # Alias for backwards compatibility, points to the original package
+  helm-schema = helm-schema-losisin;
 
   helm-unittest = callPackage ./helm-unittest.nix { };
 }
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema-losisin.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema-losisin.nix
new file mode 100644
index 000000000000..47a211d3fbec
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-schema-losisin.nix
@@ -0,0 +1,65 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "helm-schema-losisin";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "losisin";
+    repo = "helm-values-schema-json";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F4tfPZnvvagWEO25JOjtYPYDn+8k6sRH0k1UvHIQRzg=";
+  };
+
+  vendorHash = "sha256-2HnbASIZqOPM9WOlZeEQKYbkBHXBjV0JaeKKYAAwQ3w=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'main.Version=v${finalAttrs.version}'"
+  ];
+
+  postPatch = ''
+    # Remove the install and upgrade hooks
+    sed -i '/^hooks:/,+2 d' plugin.yaml
+
+    substituteInPlace {plugin.yaml,plugin.complete} \
+      --replace-fail '$HELM_PLUGIN_DIR' '${placeholder "out"}/${finalAttrs.pname}/bin'
+  '';
+
+  postInstall = ''
+    install -D plugin.complete -t $out/${finalAttrs.pname}/
+    install -m644 plugin.yaml -t $out/${finalAttrs.pname}/
+    mv $out/bin/{helm-values-schema-json,schema}
+    mv $out/bin $out/${finalAttrs.pname}
+  '';
+
+  # Unit tests try to open web server on port 0
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/${finalAttrs.pname}/bin/schema";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "schema";
+    description = "Helm plugin for generating values.schema.json from multiple values files";
+    longDescription = ''
+      Helm plugin for generating `values.schema.json` from single or
+      multiple values files. Schema can be enriched by reading
+      annotations from comments. Works only with Helm3 charts.
+    '';
+    homepage = "https://github.com/losisin/helm-values-schema-json";
+    changelog = "https://github.com/losisin/helm-values-schema-json/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ applejag ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
deleted file mode 100644
index 07da05cc59c0..000000000000
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "helm-schema";
-  version = "2.3.1";
-
-  src = fetchFromGitHub {
-    owner = "losisin";
-    repo = "helm-values-schema-json";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-F4tfPZnvvagWEO25JOjtYPYDn+8k6sRH0k1UvHIQRzg=";
-  };
-
-  vendorHash = "sha256-2HnbASIZqOPM9WOlZeEQKYbkBHXBjV0JaeKKYAAwQ3w=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X 'main.Version=v${finalAttrs.version}'"
-  ];
-
-  postPatch = ''
-    # Remove the install and upgrade hooks
-    sed -i '/^hooks:/,+2 d' plugin.yaml
-
-    substituteInPlace {plugin.yaml,plugin.complete} \
-      --replace-fail '$HELM_PLUGIN_DIR' '${placeholder "out"}/${finalAttrs.pname}/bin'
-  '';
-
-  postInstall = ''
-    install -D plugin.complete -t $out/helm-schema/
-    install -m644 plugin.yaml -t $out/helm-schema/
-    mv $out/bin/{helm-values-schema-json,schema}
-    mv $out/bin $out/helm-schema
-  '';
-
-  # Unit tests try to open web server on port 0
-  __darwinAllowLocalNetworking = true;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = "${placeholder "out"}/helm-schema/bin/schema";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    mainProgram = "schema";
-    description = "Helm plugin for generating values.schema.json from multiple values files";
-    longDescription = ''
-      Helm plugin for generating `values.schema.json` from single or
-      multiple values files. Schema can be enriched by reading
-      annotations from comments. Works only with Helm3 charts.
-    '';
-    homepage = "https://github.com/losisin/helm-values-schema-json";
-    changelog = "https://github.com/losisin/helm-values-schema-json/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ applejag ];
-    license = lib.licenses.mit;
-  };
-})
