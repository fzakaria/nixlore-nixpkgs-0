From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kilocode-cli: init at 0.4.2
Date: Thu, 13 Nov 2025 17:57:46 +0000
Message-ID: <461316.patch.82aeb4e4bcdc@nixpkgs.nixlore.dev>
In-Reply-To: <461316@nixpkgs.nixlore.dev>
References: <461316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461316/commits/82aeb4e4bcdc6e4d0f4b8650adda95bef3fe0412
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilocode-cli/package.nix | 56 ++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ki/kilocode-cli/package.nix

diff --git a/pkgs/by-name/ki/kilocode-cli/package.nix b/pkgs/by-name/ki/kilocode-cli/package.nix
new file mode 100644
index 000000000000..5ab4ed4f5f7a
--- /dev/null
+++ b/pkgs/by-name/ki/kilocode-cli/package.nix
@@ -0,0 +1,56 @@
+{
+  buildNpmPackage,
+  fetchzip,
+  lib,
+  ripgrep,
+  versionCheckHook,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "kilocode-cli";
+  version = "0.4.2";
+
+  src = fetchzip {
+    url = "https://registry.npmjs.org/@kilocode/cli/-/cli-${finalAttrs.version}.tgz";
+    hash = "sha256-pBKfthguS7YhUHdmjjqu6koGU4x2fwgMbSfDJ8B6i2Q=";
+  };
+
+  npmDepsHash = "sha256-/DdUJvR5TVR/XML5zzisU+IAGQmsjmijI5oI6d7oQeI=";
+
+  buildInputs = [
+    ripgrep
+  ];
+
+  # Disable the problematic postinstall script
+  npmFlags = [ "--ignore-scripts" ];
+
+  # After npm install, we need to handle the ripgrep dependency
+  postInstall = ''
+    # Make ripgrep available by creating a symlink or setting environment variable
+    mkdir -p node_modules/@vscode/ripgrep/bin
+    ln -s ${ripgrep}/bin/rg node_modules/@vscode/ripgrep/bin/rg
+
+    # Run the postinstall script manually if needed
+    if [ -f node_modules/@vscode/ripgrep/lib/postinstall.js ]; then
+      HOME=$TMPDIR node node_modules/@vscode/ripgrep/lib/postinstall.js || true
+    fi
+  '';
+
+  dontNpmBuild = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  doCheck = false; # there are no unit tests in the package release
+
+  meta = {
+    description = "The open-source AI coding agent. Now available in your terminal.";
+    homepage = "https://kilocode.ai/cli";
+    downloadPage = "https://www.npmjs.com/package/@kilocode/cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      pmw
+    ];
+    mainProgram = "kilocode";
+  };
+})
