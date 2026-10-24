From: "thatmlopsguy" <165834479+thatmlopsguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] octodoctor-argocd: init at 0.3.0
Date: Sat, 24 Oct 2026 10:29:06 +0000
Message-ID: <578269.patch.983f37f388c7@nixpkgs.nixlore.dev>
In-Reply-To: <578269@nixpkgs.nixlore.dev>
References: <578269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578269/commits/983f37f388c71f5db603b3f3a3a7fa23eef6971b
X-GitHub-Login: thatmlopsguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scan Argo CD clusters and manifests for bad practices and common issues.

https://github.com/OctopusDeploy/octodoctor-argocd
---
 pkgs/by-name/oc/octodoctor-argocd/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/oc/octodoctor-argocd/package.nix

diff --git a/pkgs/by-name/oc/octodoctor-argocd/package.nix b/pkgs/by-name/oc/octodoctor-argocd/package.nix
new file mode 100644
index 000000000000..119a56bb6f0c
--- /dev/null
+++ b/pkgs/by-name/oc/octodoctor-argocd/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "octodoctor-argocd";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "OctopusDeploy";
+    repo = "octodoctor-argocd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VV9echbGGzbtfJDJ0Qdl5y4bz3dvIxdzBUdPTY/Srj8=";
+  };
+
+  vendorHash = "sha256-pEwDSRnokQMI4Ckg8tvqzvkae+AyHEfk7CkdS8YS31c=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/octodoctor-argocd $out/bin/octodoctor
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scan Argo CD clusters and manifests for bad practices and common issues";
+    homepage = "https://github.com/OctopusDeploy/octodoctor-argocd";
+    changelog = "https://github.com/OctopusDeploy/octodoctor-argocd/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thatmlopsguy ];
+    mainProgram = "octodoctor";
+  };
+})
