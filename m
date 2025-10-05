From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hledger-fmt: init at 0.3.1
Date: Sun, 05 Oct 2025 21:07:41 +0000
Message-ID: <448953.patch.8537a9ae4965@nixpkgs.nixlore.dev>
In-Reply-To: <448953@nixpkgs.nixlore.dev>
References: <448953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448953/commits/8537a9ae4965d1c79e100b214fb2d7b0785d2b85
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hledger-fmt/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/hl/hledger-fmt/package.nix

diff --git a/pkgs/by-name/hl/hledger-fmt/package.nix b/pkgs/by-name/hl/hledger-fmt/package.nix
new file mode 100644
index 000000000000..bb5d8fe1b2d9
--- /dev/null
+++ b/pkgs/by-name/hl/hledger-fmt/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hledger-fmt";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "mondeja";
+    repo = "hledger-fmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5dPKSUJLxQ5WXZefuwr3wLhr3MNzy+dzpJkgKFU0/SE=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  cargoHash = "sha256-yErH9AyfBZF0PByqViVhXHB/FAc0awz4bOyAHtcHe0s=";
+
+  # Tests try to invoke the binary from "target/debug/hledger-fmt"
+  # https://github.com/mondeja/hledger-fmt/blob/783abdb32eefb20195c7e9562858552935bb9c8e/src/cli/tests.rs#L5
+  postPatch = ''
+    substituteInPlace src/cli/tests.rs --replace-fail \
+      'target/debug' "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$cargoCheckType"
+  '';
+
+  buildFeatures = [
+    "manpages"
+  ];
+
+  postInstall = ''
+    installManPage --name hledger-fmt.1 \
+      "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/assets/example.1"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Opinionated hledger's journal files formatter";
+    homepage = "https://github.com/mondeja/hledger-fmt";
+    changelog = "https://github.com/mondeja/hledger-fmt/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dwoffinden ];
+    mainProgram = "hledger-fmt";
+  };
+})
