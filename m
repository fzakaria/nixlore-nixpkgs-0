From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvaf: init at 24.0.1
Date: Thu, 06 Aug 2026 10:46:40 +0000
Message-ID: <549836.patch.5b0eec5ae26b@nixpkgs.nixlore.dev>
In-Reply-To: <549836@nixpkgs.nixlore.dev>
References: <549836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549836/commits/5b0eec5ae26b4a534e83fe83659a200c92a23149
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
Assisted-by: DeepSeek V4 Flash Free, which helped in fixing build
failures.
---
 pkgs/by-name/op/openvaf/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/op/openvaf/package.nix

diff --git a/pkgs/by-name/op/openvaf/package.nix b/pkgs/by-name/op/openvaf/package.nix
new file mode 100644
index 000000000000..6f447112b706
--- /dev/null
+++ b/pkgs/by-name/op/openvaf/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  llvmPackages,
+}:
+
+rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (finalAttrs: {
+  pname = "openvaf";
+  version = "24.0.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenVAF";
+    repo = "OpenVAF-Reloaded";
+    rev = "v${finalAttrs.version}mob";
+    hash = "sha256-wZMZpg4X7yRVssGv8U6dupawTtzs7CLbYhaMBlxxBKo=";
+  };
+
+  cargoHash = "sha256-+jvaiBCmjd3RrlES+Sc1SskEMOtO1ykOdInMTH/Gazo=";
+
+  nativeBuildInputs = [
+    llvmPackages.llvm
+  ];
+
+  buildFeatures = [
+    "llvm${lib.versions.major llvmPackages.llvm.version}"
+  ];
+
+  cargoBuildFlags = [
+    "--package"
+    "openvaf-driver"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "openvaf-driver"
+  ];
+
+  # This is required or else nothing will build
+  hardeningDisable = [
+    "pic"
+    "zerocallusedregs"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Verilog-A compiler";
+    homepage = "https://github.com/OpenVAF/OpenVAF-Reloaded";
+    changelog = "https://github.com/OpenVAF/OpenVAF-Reloaded/releases/tag/v${finalAttrs.version}mob";
+    mainProgram = "openvaf-r";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
