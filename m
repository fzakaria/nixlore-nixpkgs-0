From: "Marco Bulgarini" <marco.bulgarini@hivemq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubernetes-helmPlugins.helm-schema-dadav: init at 0.21.2
Date: Sat, 28 Feb 2026 16:35:10 +0000
Message-ID: <495252.patch.cacfedc9422f@nixpkgs.nixlore.dev>
In-Reply-To: <495252@nixpkgs.nixlore.dev>
References: <495252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495252/commits/cacfedc9422f402d044cb8ed6c049d6432b85d46
X-GitHub-Login: blacksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marco Bulgarini <marco.bulgarini@hivemq.com>
---
 .../cluster/helm/plugins/default.nix          |  2 +
 .../helm/plugins/helm-schema-dadav.nix        | 50 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-schema-dadav.nix

diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index 1b99112f116b..da16f4b7b99f 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -18,6 +18,8 @@ in
 
   helm-secrets = callPackage ./helm-secrets.nix { };
 
+  helm-schema-dadav = callPackage ./helm-schema-dadav.nix { };
+
   inherit helm-schema-losisin;
 
   # Alias for backwards compatibility, points to the original package
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema-dadav.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema-dadav.nix
new file mode 100644
index 000000000000..7e3a0ba09387
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-schema-dadav.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "helm-schema-dadav";
+  version = "0.21.2";
+
+  src = fetchFromGitHub {
+    owner = "dadav";
+    repo = "helm-schema";
+    tag = finalAttrs.version;
+    hash = "sha256-nN+i0HrgybS/fyhyEaAb/VH24noyV7dE4svrEhH8cs8=";
+  };
+
+  vendorHash = "sha256-JV9/za2NeRmWTLrP9Urr5Ak/Am85uFTq+hFgTurtPUU=";
+
+  subPackages = [ "cmd/helm-schema" ];
+
+  env.CGO_ENABLED = 0;
+
+  postPatch = ''
+    # Remove the install and upgrade hooks
+    sed -i '/^hooks:/,+2 d' plugin.yaml
+  '';
+
+  postInstall = ''
+    install -dm755 $out/${finalAttrs.pname}
+    mv $out/bin $out/${finalAttrs.pname}/
+    install -m644 -Dt $out/${finalAttrs.pname} plugin.yaml
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/${finalAttrs.pname}/bin/helm-schema";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "helm-schema";
+    description = "Helm plugin for generating JSON schemas from Helm charts values files";
+    homepage = "https://github.com/dadav/helm-schema";
+    changelog = "https://github.com/dadav/helm-schema/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+  };
+})
