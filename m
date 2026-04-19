From: "Ian Macalinao" <github@igm.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-buffa-packaging: init at 0.9.2
Date: Sun, 19 Apr 2026 22:13:40 +0000
Message-ID: <511580.patch.9e5d969a7186@nixpkgs.nixlore.dev>
In-Reply-To: <511580@nixpkgs.nixlore.dev>
References: <511580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511580/commits/9e5d969a718625016de32fdccc943f410d8468b9
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protoc-gen-buffa-packaging/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-buffa-packaging/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-buffa-packaging/package.nix b/pkgs/by-name/pr/protoc-gen-buffa-packaging/package.nix
new file mode 100644
index 000000000000..27d7a74bb501
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-buffa-packaging/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "protoc-gen-buffa-packaging";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "anthropics";
+    repo = "buffa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D0PWwALMdZ9NeAdfvOmiygrRQRGUrb45JzbndPPLgW0=";
+  };
+
+  cargoHash = "sha256-V7Oh4z4MLPazA/KZlsxMEsOZbewyPsvbwJ6QVgsoz/0=";
+
+  cargoBuildFlags = [
+    "-p"
+    "protoc-gen-buffa-packaging"
+  ];
+
+  cargoTestFlags = [
+    "-p"
+    "protoc-gen-buffa-packaging"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Protoc plugin that emits a mod.rs module tree for buffa per-file output";
+    homepage = "https://github.com/anthropics/buffa";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ macalinao ];
+    mainProgram = "protoc-gen-buffa-packaging";
+  };
+})
