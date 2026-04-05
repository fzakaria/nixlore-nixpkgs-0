From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gradient-cli: init at 2.0.0
Date: Sun, 05 Apr 2026 15:31:23 +0000
Message-ID: <506976.patch.633227deba20@nixpkgs.nixlore.dev>
In-Reply-To: <506976@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976/commits/633227deba20256e84801c55d13f2ad450cd58c5
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient-cli/package.nix | 64 ++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradient-cli/package.nix

diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
new file mode 100644
index 000000000000..e60a42d483ca
--- /dev/null
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  gradient,
+  installShellFiles,
+  libgit2,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  zlib,
+  zstd,
+  withEval ? false,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gradient-cli";
+  inherit (gradient) version src;
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/cli";
+
+  cargoHash = "sha256-Q0sUI1uQ0zmra9s6u1lRFgDNaF9w+6Es2fQffMvh6+A=";
+
+  buildFeatures = [ "nix" ] ++ lib.optional withEval "eval";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ]
+  ++ lib.optional withEval rustPlatform.bindgenHook;
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+    zstd
+  ]
+  ++ lib.optional withEval gradient.nix;
+
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  # The builder's stdout is a terminal, so plain output gets colored.
+  checkFlags = [ "--skip=output::tests::a_piped_run_stays_plain" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gradient \
+      --bash <($out/bin/gradient completion bash) \
+      --fish <($out/bin/gradient completion fish) \
+      --zsh <($out/bin/gradient completion zsh)
+  '';
+
+  meta = {
+    description = "Nix-CI for Teams (command line client)";
+    inherit (gradient.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+    mainProgram = "gradient";
+  };
+})
