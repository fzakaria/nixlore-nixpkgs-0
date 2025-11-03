From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headson: init at 0.17.1
Date: Mon, 03 Nov 2025 00:55:18 +0000
Message-ID: <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950/commits/2ff05e71b2a38cc3e3e649af7cf152ffdc5ca8e5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headson/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/he/headson/package.nix

diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
new file mode 100644
index 000000000000..45025183d4ac
--- /dev/null
+++ b/pkgs/by-name/he/headson/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "headson";
+  version = "0.17.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kantord";
+    repo = "headson";
+    tag = "headson-v${finalAttrs.version}";
+    hash = "sha256-m5VAW38RrvnQddbFPndAJYygtczPZV57sfDIZYAEWBc=";
+    # The repository root has both LICENSE and License (a stray copy of the
+    # yaml-test-suite license), which collide on case-insensitive filesystems
+    # and give Darwin a different source hash.  Remove both so that every
+    # platform sees the same tree.
+    postFetch = ''
+      rm -f "$out/LICENSE" "$out/License"
+    '';
+  };
+
+  cargoHash = "sha256-Sv8jMzkKC6EFSrrFEWA5EvK51LD44erTpkdRco4OrQY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd hson \
+      --bash <("$out/bin/hson" --completions bash) \
+      --fish <("$out/bin/hson" --completions fish) \
+      --zsh <("$out/bin/hson" --completions zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "headson-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "`head`/`tail` for structured data";
+    longDescription = ''
+      Structure-aware `head`/`tail` for JSON and YAML.  Get a compact
+      preview that shows both the shape and representative values of
+      your data, all within a strict byte budget.  (Just like
+      `head`/`tail`, `headson` can also work with unstructured text
+      files.)
+    '';
+    homepage = "https://github.com/kantord/headson";
+    changelog = "https://github.com/kantord/headson/blob/headson-v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "hson";
+  };
+})
