From: "Antonio Cotos" <acf981@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sping: init at 1.6.0
Date: Thu, 01 Oct 2026 23:03:41 +0000
Message-ID: <569222.patch.2352d410eb23@nixpkgs.nixlore.dev>
In-Reply-To: <569222@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222/commits/2352d410eb2365f271717c25e2d6fe26278a4db5
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sp/sping/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/sp/sping/package.nix

diff --git a/pkgs/by-name/sp/sping/package.nix b/pkgs/by-name/sp/sping/package.nix
new file mode 100644
index 000000000000..ef3243ec81c0
--- /dev/null
+++ b/pkgs/by-name/sp/sping/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sping";
+  version = "1.6.0";
+
+  __structuredAttrs = true;
+  # The tests connect to TCP listeners on the loopback address.
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "LambdaBytes";
+    repo = "sping";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ewttcciX/CYTqQFFaTpCHAzcDT/N1S3sLMew/luYkas=";
+  };
+
+  cargoHash = "sha256-25JrJrMyVx3GGC7PzKaF3bSR3dcr5zNrrfqCyh4Hk+8=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # The Darwin build sandbox does not let /sbin/ifconfig run, and a test
+  # lists the interfaces with it: use the one from nixpkgs.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/context/iface.rs --replace-fail /sbin/ifconfig ${lib.getExe' darwin.network_cmds "ifconfig"}
+  '';
+
+  # build.rs writes the man page and the shell completions to
+  # SPING_ASSETS_DIR, an absolute path ($OUT_DIR/assets otherwise).
+  preBuild = ''
+    export SPING_ASSETS_DIR="$PWD/target/assets"
+  '';
+
+  postInstall = ''
+    installManPage target/assets/man/sping.1
+    installShellCompletion --bash target/assets/completions/sping.bash
+    installShellCompletion --zsh target/assets/completions/_sping
+    installShellCompletion --fish target/assets/completions/sping.fish
+  '';
+
+  meta = {
+    description = "Terminal-native real-time connectivity monitor with network context diagnostics";
+    homepage = "https://github.com/LambdaBytes/sping";
+    changelog = "https://github.com/LambdaBytes/sping/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "sping";
+    maintainers = [ lib.maintainers.LambdaBytes ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
