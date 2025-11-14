From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtui: init at 0.0.26
Date: Fri, 14 Nov 2025 13:17:47 +0000
Message-ID: <461574.patch.a37c73312cb6@nixpkgs.nixlore.dev>
In-Reply-To: <461574@nixpkgs.nixlore.dev>
References: <461574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461574/commits/a37c73312cb6c857597fa7210840c8322163ab7d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtui/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/yo/youtui/package.nix

diff --git a/pkgs/by-name/yo/youtui/package.nix b/pkgs/by-name/yo/youtui/package.nix
new file mode 100644
index 000000000000..c0953c987d1a
--- /dev/null
+++ b/pkgs/by-name/yo/youtui/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  openssl,
+  alsa-lib,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "youtui";
+  version = "0.0.26";
+
+  src = fetchFromGitHub {
+    owner = "nick42d";
+    repo = "youtui";
+    tag = "youtui/v${finalAttrs.version}";
+    hash = "sha256-OcAoaIpM6EA2ZrvPEnSzYZrRf7AakwTSEvjMm7g2xfE=";
+  };
+
+  cargoHash = "sha256-/ThEvscSrdZDNJxa+aLacg3/jnkQmevdDJngnHoGgaw=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    openssl
+    alsa-lib
+  ];
+
+  doCheck = false; # All tests require network access
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd youtui \
+      --bash <($out/bin/youtui --generate-completions bash) \
+      --fish <($out/bin/youtui --generate-completions fish) \
+      --zsh <($out/bin/youtui --generate-completions zsh)
+  '';
+
+  meta = {
+    description = "TUI for YouTube Music written in Rust";
+    homepage = "https://github.com/nick42d/youtui";
+    changelog = "https://github.com/nick42d/youtui/releases/tag/youtui%2Fv${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aleksana ];
+    mainProgram = "youtui";
+  };
+})
