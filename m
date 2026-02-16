From: "schlich" <ty.schlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xs: init at 0.11.0
Date: Mon, 16 Feb 2026 15:05:49 +0000
Message-ID: <491073.patch.36d91e6655f5@nixpkgs.nixlore.dev>
In-Reply-To: <491073@nixpkgs.nixlore.dev>
References: <491073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491073/commits/36d91e6655f54a0f4a2513d2bd7151d3059cfe98
X-GitHub-Login: schlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xs/package.nix | 50 ++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/xs/xs/package.nix

diff --git a/pkgs/by-name/xs/xs/package.nix b/pkgs/by-name/xs/xs/package.nix
new file mode 100644
index 000000000000..b5b55d3504b9
--- /dev/null
+++ b/pkgs/by-name/xs/xs/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenvNoCC,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xs";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "cablehead";
+    repo = "xs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M6HDYwKmrQEzDVhgZkDh8PDABa7UOU+9Z/dQH8kCR5Q=";
+  };
+
+  cargoHash = "sha256-eK0VFbtI8ETfK7lJLaIUNTFuF4La9zVVGzki7DTgU4I=";
+
+  # Darwin needs bindgenHook for libproc
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    rustPlatform.bindgenHook
+  ];
+  checkFlags = [
+    # call to ping probably blocked in nix-build sandbox
+    "--skip=ping"
+    "--skip=network"
+  ];
+  dontUseCargoParallelTests = true;
+  __darwinAllowLocalNetworking = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local-first event streaming for building reactive workflows and automation";
+    homepage = "https://github.com/cablehead/xs";
+    changelog = "https://github.com/cablehead/xs/blob/v${finalAttrs.version}/changes/v${finalAttrs.version}.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      schlich
+    ];
+    mainProgram = "xs";
+  };
+})
