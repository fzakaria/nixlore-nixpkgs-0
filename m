From: "Ian Macalinao" <github@igm.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-buffa: init at 0.9.2
Date: Sun, 19 Apr 2026 10:21:50 +0000
Message-ID: <511348.patch.f5200372b486@nixpkgs.nixlore.dev>
In-Reply-To: <511348@nixpkgs.nixlore.dev>
References: <511348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511348/commits/f5200372b486d4707fd8a3d52b4f9c4192ee4220
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-buffa/package.nix | 43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-buffa/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-buffa/package.nix b/pkgs/by-name/pr/protoc-gen-buffa/package.nix
new file mode 100644
index 000000000000..ba95751af390
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-buffa/package.nix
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
+  pname = "protoc-gen-buffa";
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
+    "protoc-gen-buffa"
+  ];
+
+  cargoTestFlags = [
+    "-p"
+    "protoc-gen-buffa"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Protoc plugin for generating Rust code with buffa";
+    homepage = "https://github.com/anthropics/buffa";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ macalinao ];
+    mainProgram = "protoc-gen-buffa";
+  };
+})
