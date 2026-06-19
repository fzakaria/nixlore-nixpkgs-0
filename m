From: "Kei Nakayama" <kei.of.nakayama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vibe: init at 2.0.0
Date: Fri, 19 Jun 2026 03:29:30 +0000
Message-ID: <533170.patch.55a722f33c57@nixpkgs.nixlore.dev>
In-Reply-To: <533170@nixpkgs.nixlore.dev>
References: <533170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533170/commits/55a722f33c575379ebf26b3732f5c41c8dcec238
X-GitHub-Login: kexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/vi/vibe/package.nix | 66 ++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/vi/vibe/package.nix

diff --git a/pkgs/by-name/vi/vibe/package.nix b/pkgs/by-name/vi/vibe/package.nix
new file mode 100644
index 000000000000..f45e71a16b9d
--- /dev/null
+++ b/pkgs/by-name/vi/vibe/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vibe";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kexi";
+    repo = "vibe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p3lZVlsHT+wifoqQIO81jIh0OJywwwTjt/7UbhIaw5w=";
+  };
+
+  # Cargo workspace and lockfile live in the rust/ subdirectory.
+  cargoRoot = "rust";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-ZusHniKic9AbZk5USbB6eAE8OPVhM9+GMm5JKToWlsU=";
+
+  # Build only the shipped binary crate (mirrors `cargo build -p vibe`).
+  cargoBuildFlags = [
+    "-p"
+    "vibe"
+  ];
+
+  # Surface the packaging origin to build.rs. VIBE_BUILD_COMMIT is deliberately
+  # left unset: there is no git in the sandbox and build.rs already falls back to
+  # an empty commit, so the embedded version stays "2.0.0".
+  env = {
+    VIBE_BUILD_DISTRIBUTION = "nixpkgs";
+    VIBE_BUILD_ENV = "nixpkgs";
+  };
+
+  # rustls/aws-lc-rs links libgcc_s at runtime on Linux; buildRustPackage runs
+  # autoPatchelfHook there and needs the shared lib present.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  # The workspace test suite needs git, a populated worktree, and filesystem
+  # fixtures unavailable in the Nix sandbox; tests run upstream in CI instead.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git worktree helper CLI";
+    homepage = "https://github.com/kexi/vibe";
+    changelog = "https://github.com/kexi/vibe/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "vibe";
+    maintainers = with lib.maintainers; [ kexi ];
+    platforms = lib.platforms.unix;
+  };
+})
