From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lepton-jpeg-util: init at 0.5.3
Date: Fri, 16 Jan 2026 02:59:31 +0000
Message-ID: <480570.patch.0d007765c655@nixpkgs.nixlore.dev>
In-Reply-To: <480570@nixpkgs.nixlore.dev>
References: <480570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480570/commits/0d007765c655aab93d346446cd0472a0d716df95
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lepton-jpeg-util/package.nix | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/le/lepton-jpeg-util/package.nix

diff --git a/pkgs/by-name/le/lepton-jpeg-util/package.nix b/pkgs/by-name/le/lepton-jpeg-util/package.nix
new file mode 100644
index 000000000000..212aeff6362d
--- /dev/null
+++ b/pkgs/by-name/le/lepton-jpeg-util/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lepton-jpeg-util";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "lepton_jpeg_rust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DfVgQGGnrOOa/UdkYHSENbtxkbR0cTe08uglUM2hfGI=";
+  };
+
+  cargoHash = "sha256-AryHUFB6EWSUvKs+lBI16+A27VfRsr6aUtrwsiZxT28=";
+
+  buildAndTestSubdir = "util";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Port of DropBox Lepton compression to Rust";
+    changelog = "https://github.com/microsoft/lepton_jpeg_rust/releases/tag/v${finalAttrs.version}";
+    mainProgram = "lepton_jpeg_util";
+    homepage = "https://github.com/microsoft/lepton_jpeg_rust";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ skohtv ];
+  };
+})
