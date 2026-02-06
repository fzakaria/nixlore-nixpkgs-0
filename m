From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radar: init at 0.8.2
Date: Fri, 06 Feb 2026 23:23:05 +0000
Message-ID: <487792.patch.b5c8cdcc35bc@nixpkgs.nixlore.dev>
In-Reply-To: <487792@nixpkgs.nixlore.dev>
References: <487792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487792/commits/b5c8cdcc35bc7077ef8cf18197c6aa5918311bb0
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radar/package.nix | 69 +++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ra/radar/package.nix

diff --git a/pkgs/by-name/ra/radar/package.nix b/pkgs/by-name/ra/radar/package.nix
new file mode 100644
index 000000000000..947346650f3e
--- /dev/null
+++ b/pkgs/by-name/ra/radar/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  buildNpmPackage,
+}:
+let
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "skyhook-io";
+    repo = "radar";
+    tag = "v${version}";
+    hash = "sha256-b7iEptbf4KcBWO9nPfbfYWKJGsokT8Nnz7W4u6SRg24=";
+  };
+
+  webui = buildNpmPackage {
+    pname = "radar-ui";
+    inherit version src;
+    sourceRoot = "${src.name}/web";
+    npmDepsHash = "sha256-JzwUwVW1Mi3prP2ZVoL29G15V2F3Z8mGD3iO0DQFL3Q=";
+
+    installPhase = ''
+      mkdir -p $out/share
+      mv dist $out/share/
+    '';
+  };
+in
+
+buildGoModule (finalAttrs: {
+  pname = "radar";
+  inherit version src;
+
+  vendorHash = "sha256-q/+MZrrY9QPh+yYK5UKXOwXloB3IqEUHGVwd6+yp+3s=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  preBuild = ''
+    mkdir -p internal/static/dist
+    cp -r ${webui}/share/dist/* internal/static/dist
+  '';
+
+  postInstall = ''
+    mv $out/bin/explorer $out/bin/${finalAttrs.meta.mainProgram}
+    # Create a symbolic link to the binary under the name `kubectl-radar`
+    # to make it detectable as a kubectl plugin. This is also done in the official install script ${src}/install.sh
+    ln -s $out/bin/${finalAttrs.meta.mainProgram} $out/bin/kubectl-radar
+  '';
+
+  doInstallCheck = true;
+  nativeInstallHooks = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern Kubernetes visibility. Topology, event timeline, and service traffic — plus resource browsing and Helm management";
+    homepage = "https://github.com/skyhook-io/radar";
+    changelog = "https://github.com/skyhook-io/radar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "radar";
+  };
+})
