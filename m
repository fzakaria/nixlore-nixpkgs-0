From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taws: init at 1.2.1
Date: Sat, 04 Jul 2026 16:41:56 +0000
Message-ID: <538434.patch.94143794fa17@nixpkgs.nixlore.dev>
In-Reply-To: <538434@nixpkgs.nixlore.dev>
References: <538434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538434/commits/94143794fa17ce4d0e40a6e007b2d11a62be0a40
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taws/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ta/taws/package.nix

diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
new file mode 100644
index 000000000000..e222c05139b9
--- /dev/null
+++ b/pkgs/by-name/ta/taws/package.nix
@@ -0,0 +1,54 @@
+{
+  buildPackages,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "taws";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "huseyinbabal";
+    repo = "taws";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-76dC5ZLhQkItqGdWkq+U8mzimjDAAkzzpopx8ZPHCx4=";
+  };
+
+  cargoHash = "sha256-62Pk1RRx0eErGWNCYEyw0jFoNp97a+1kn5brgd81P5k=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postInstall =
+    let
+      taws =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/taws"
+        else
+          lib.getExe buildPackages.taws;
+    in
+    ''
+      installShellCompletion --cmd taws \
+        --bash <(${taws} completion bash) \
+        --fish <(${taws} completion fish) \
+        --zsh <(${taws} completion zsh)
+    '';
+
+  meta = {
+    description = "Terminal-based AWS resource viewer and manager";
+    homepage = "https://github.com/huseyinbabal/taws";
+    changelog = "https://github.com/huseyinbabal/taws/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "taws";
+    maintainers = [ lib.maintainers.EpicEric ];
+    platforms = lib.platforms.all;
+  };
+})
