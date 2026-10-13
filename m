From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncr: init at 1.1.1
Date: Tue, 13 Oct 2026 04:49:20 +0000
Message-ID: <573488.patch.a3a0f95e1764@nixpkgs.nixlore.dev>
In-Reply-To: <573488@nixpkgs.nixlore.dev>
References: <573488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573488/commits/a3a0f95e1764305551bf4aebf1534db30eeaf2e2
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncr/package.nix | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/nc/ncr/package.nix

diff --git a/pkgs/by-name/nc/ncr/package.nix b/pkgs/by-name/nc/ncr/package.nix
new file mode 100644
index 000000000000..81711ff2a1b5
--- /dev/null
+++ b/pkgs/by-name/nc/ncr/package.nix
@@ -0,0 +1,56 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  makeBinaryWrapper,
+  nix,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ncr";
+  version = "1.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "greyxp1";
+    repo = "ncr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z7XfnluTmUcX+XZ8AIFyNVPuN4xuRA5beqpOmWq+CT0=";
+  };
+
+  cargoHash = "sha256-jDt3hChF9/vmhIj8KfQ9eZSqJBwzOPK8Y1BsjLqQDRE=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    for assets in target/*/release/build/ncr-*/out; do
+      installManPage "$assets/ncr.1"
+      installShellCompletion "$assets"/ncr.{bash,fish,nu} --zsh "$assets/_ncr"
+      install -Dm644 "$assets/ncr.elv" "$out/share/elvish/lib/ncr.elv"
+      install -Dm644 "$assets/_ncr.ps1" "$out/share/powershell/ncr.Completion.ps1"
+    done
+    install -Dm644 LICENSE "$out/share/doc/ncr/LICENSE"
+
+    # Prefer the user's Nix or Lix installation.
+    wrapProgram "$out/bin/ncr" --suffix PATH : ${lib.makeBinPath [ nix ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Evaluation time and closure reports for Nix configurations";
+    homepage = "https://github.com/greyxp1/ncr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.greyxp1 ];
+    mainProgram = "ncr";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
