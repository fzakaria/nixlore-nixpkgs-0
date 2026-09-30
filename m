From: "mortebrume" <me@mortebrume.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yayamlls: init at 0.3.2
Date: Wed, 30 Sep 2026 14:18:33 +0000
Message-ID: <568674.patch.4004febf1408@nixpkgs.nixlore.dev>
In-Reply-To: <568674@nixpkgs.nixlore.dev>
References: <568674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568674/commits/4004febf1408f8b98c9dc24f5e1bb84eb62165e6
X-GitHub-Login: mortebrume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yayamlls/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ya/yayamlls/package.nix

diff --git a/pkgs/by-name/ya/yayamlls/package.nix b/pkgs/by-name/ya/yayamlls/package.nix
new file mode 100644
index 000000000000..5715c0ed4475
--- /dev/null
+++ b/pkgs/by-name/ya/yayamlls/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "yayamlls";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "home-operations";
+    repo = "yayamlls";
+    tag = finalAttrs.version;
+    hash = "sha256-DmvqtaPeymYJD9n0Kd4+j1xnGhNnMwRYWIcIfFF705k=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-cHOVyjlY+xZ/4mcR//GCfhc/yCQrWxru368NLyTi5ko=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Schema-driven YAML language server with Kubernetes and Flux support";
+    homepage = "https://github.com/home-operations/yayamlls";
+    changelog = "https://github.com/home-operations/yayamlls/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mortebrume ];
+    mainProgram = "yayamlls";
+  };
+})
