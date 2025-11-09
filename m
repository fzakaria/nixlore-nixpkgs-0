From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-vault: init at 1.1.4
Date: Sun, 09 Nov 2025 21:52:39 +0000
Message-ID: <460169.patch.9e687756127c@nixpkgs.nixlore.dev>
In-Reply-To: <460169@nixpkgs.nixlore.dev>
References: <460169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460169/commits/9e687756127c607992461d76afbcc295685263b2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-vault/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ss/ssh-vault/package.nix

diff --git a/pkgs/by-name/ss/ssh-vault/package.nix b/pkgs/by-name/ss/ssh-vault/package.nix
new file mode 100644
index 000000000000..c64780fb1cdf
--- /dev/null
+++ b/pkgs/by-name/ss/ssh-vault/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ssh-vault";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "ssh-vault";
+    repo = "ssh-vault";
+    tag = finalAttrs.version;
+    hash = "sha256-qAALDpspHR2pHo8T1QgHrazO128u9CqoibwIzmgAj1s=";
+  };
+
+  cargoHash = "sha256-uEucFplvFZNTJU/PmyLsehYmlxTvBW4lUNG6pKu6EhM=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  # `test_setup_io` requires to be executed in an interactive shell
+  checkFlags = [
+    "--skip"
+    "vault::dio::tests::test_setup_io"
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    mkdir --parents $HOME/.ssh/vault
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Encrypt/decrypt using SSH keys";
+    homepage = "https://github.com/ssh-vault/ssh-vault";
+    changelog = "https://github.com/ssh-vault/ssh-vault/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ssh-vault";
+  };
+})
