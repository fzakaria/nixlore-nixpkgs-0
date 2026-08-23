From: "vshulcz" <vshulcz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deja-vu: init at 0.18.0
Date: Sun, 23 Aug 2026 18:04:21 +0000
Message-ID: <555813.patch.8c39a40b0ce6@nixpkgs.nixlore.dev>
In-Reply-To: <555813@nixpkgs.nixlore.dev>
References: <555813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555813/commits/8c39a40b0ce6a6921be3f9ff0c79fcedf9acd5c0
X-GitHub-Login: vshulcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deja-vu/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/de/deja-vu/package.nix

diff --git a/pkgs/by-name/de/deja-vu/package.nix b/pkgs/by-name/de/deja-vu/package.nix
new file mode 100644
index 000000000000..8ff3aff77245
--- /dev/null
+++ b/pkgs/by-name/de/deja-vu/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "deja-vu";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "vshulcz";
+    repo = "deja-vu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h6YSQdbs5t49CeYbuI7QKtbrbVzYVZwtQDmN39bnINo=";
+  };
+
+  # No third-party dependencies: the module has no go.sum.
+  vendorHash = null;
+
+  subPackages = [ "cmd/deja" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd deja \
+      --bash <($out/bin/deja completion bash) \
+      --fish <($out/bin/deja completion fish) \
+      --zsh <($out/bin/deja completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local searchable memory over the session histories coding agents already write";
+    longDescription = ''
+      deja indexes the session transcripts that coding agents write to disk —
+      Claude Code, Codex, Cursor, opencode, Zed and others — including sessions
+      from before it was installed, and searches them from the command line or
+      through an MCP server the agents can call.
+
+      Indexing and search are local: BM25 over the transcripts, no model and no
+      embeddings, and credentials are redacted as the index is built.
+    '';
+    homepage = "https://github.com/vshulcz/deja-vu";
+    changelog = "https://github.com/vshulcz/deja-vu/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "deja";
+  };
+})
