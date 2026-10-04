From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] acme-proxy: init at 0.5.0
Date: Sun, 04 Oct 2026 01:34:35 +0000
Message-ID: <570017.patch.ab1c5c60968d@nixpkgs.nixlore.dev>
In-Reply-To: <570017@nixpkgs.nixlore.dev>
References: <570017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570017/commits/ab1c5c60968d98b2070773074c17aa5bf8883dbb
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-proxy/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ac/acme-proxy/package.nix

diff --git a/pkgs/by-name/ac/acme-proxy/package.nix b/pkgs/by-name/ac/acme-proxy/package.nix
new file mode 100644
index 000000000000..e6c9c8314088
--- /dev/null
+++ b/pkgs/by-name/ac/acme-proxy/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "acme-proxy";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acme-proxy";
+    repo = "acme-proxy";
+    tag = finalAttrs.version;
+    hash = "sha256-fcDMuDQDA71Pmy3GD0oUL9PVWUgO0LtWm5fES2ht/2k=";
+  };
+
+  cargoHash = "sha256-FZs90u65DlOkDebAKQtaD2htH+7VmFtA+UYLU0q4EMc=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Workspace member tests are not built by the default cargo invocation; the
+  # crate-level integration tests in `src/` are exercised by `cargo nextest`
+  # upstream rather than `cargo test`. Skip the standard `cargo test`.
+  doCheck = false;
+
+  # Shell completions and a man page are emitted by clap into $out by the
+  # binary itself; install them if the host can run the just-built tool.
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd acme-proxy \
+      --bash <($out/bin/acme-proxy completions bash) \
+      --fish <($out/bin/acme-proxy completions fish) \
+      --zsh <($out/bin/acme-proxy completions zsh)
+
+    installManPage --name acme-proxy.1 <($out/bin/acme-proxy man)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ACME (RFC 8555) server in Rust, issuing from a local CA, relaying to an upstream CA, or delegating to a script";
+    homepage = "https://github.com/acme-proxy/acme-proxy";
+    changelog = "https://github.com/acme-proxy/acme-proxy/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "acme-proxy";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ ser ];
+  };
+})
