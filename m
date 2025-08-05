From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-doc2readme: init at 0.7.3
Date: Tue, 05 Aug 2025 08:06:56 +0000
Message-ID: <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
In-Reply-To: <431108@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108/commits/0132554da70ba8df6ac07edb078946568fc984e7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-doc2readme/package.nix | 58 ++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-doc2readme/package.nix

diff --git a/pkgs/by-name/ca/cargo-doc2readme/package.nix b/pkgs/by-name/ca/cargo-doc2readme/package.nix
new file mode 100644
index 000000000000..bbd6a18d055e
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-doc2readme/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitea,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-doc2readme";
+  version = "0.7.3";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "msrd0";
+    repo = "cargo-doc2readme";
+    tag = finalAttrs.version;
+    hash = "sha256-wkiUpU7AGZYwtlquPmgkJkyWBdQ0KqyDApMYetP48Y0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-GwVcV4bA8cHC9gmabrrRVT9J/IhFNlw8YdredJonCiY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Requires fetching crates from the network
+  checkFlags = [ "--skip=tests/pass/multi-version" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cargo-doc2readme \
+      --bash <($out/bin/cargo-doc2readme completion bash) \
+      --fish <($out/bin/cargo-doc2readme completion fish) \
+      --zsh <($out/bin/cargo-doc2readme completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Create a readme file containing the rustdoc comments from your code";
+    longDescription = ''
+      `cargo doc2readme` is a cargo subcommand to create a readme file
+      to display on Codeberg, GitHub or crates.io, containing the
+      rustdoc comments from your code.
+    '';
+    homepage = "https://codeberg.org/msrd0/cargo-doc2readme";
+    changelog = "https://codeberg.org/msrd0/cargo-doc2readme/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "cargo-doc2readme";
+  };
+})
