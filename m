From: "Panagiotis Moustafellos" <pmoust@nofire.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] brig: init at 0.5.0
Date: Sun, 01 Nov 2026 16:49:49 +0000
Message-ID: <581828.patch.2b9a03deb0c6@nixpkgs.nixlore.dev>
In-Reply-To: <581828@nixpkgs.nixlore.dev>
References: <581828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581828/commits/2b9a03deb0c66b260a3eb57bbf3e5071ee1203b9
X-GitHub-Login: pmoust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brig runs a coding agent in a microVM and hands it one project directory
and the credentials named for it. The package holds the CLI, the session
daemon and the credential broker, built from source. The runtime Brig
drives is not packaged here: hull on macOS is a signed binary, and the
Linux runtime bundle builds urunc from an unreleased branch. The package
file says so and `brig doctor` names what is missing.

The attribute was held by sahib/brig, a file synchronisation tool on
IPFS, until the previous commit removed it as unmaintained.

https://github.com/brig-sh/brig/releases/tag/v0.5.0
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 pkgs/by-name/br/brig/package.nix              | 86 +++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/br/brig/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea137dbf30c9..fe3abdc09f11 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -213,6 +213,8 @@
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
+- `brig` now packages [brig-sh/brig](https://github.com/brig-sh/brig), a sandbox that runs coding agents in a microVM. The previous `brig`, the file synchronisation tool from sahib/brig, was removed because upstream no longer maintains it.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - `easytier` has been updated to 2.7.0 and is stricter about its configuration:
diff --git a/pkgs/by-name/br/brig/package.nix b/pkgs/by-name/br/brig/package.nix
new file mode 100644
index 000000000000..0ca5457a619d
--- /dev/null
+++ b/pkgs/by-name/br/brig/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "brig";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "brig-sh";
+    repo = "brig";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HPkr/fHTi8QHIR09PVTDMAPefdtV6K9kYXVLdtbPupY=";
+  };
+
+  vendorHash = "sha256-513twbhAd5XxpvGisWoCGwmIFtK0fypViOOBpMNjNEQ=";
+
+  subPackages = [
+    "cmd/brig"
+    "cmd/brigd"
+    "cmd/brig-broker"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  # The binary reads the tag and commit the Go toolchain embeds from a git
+  # checkout. A tarball carries none, so the values are passed here, the way
+  # the upstream Makefile does for a worktree. Without them `brig version`
+  # prints "dev".
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/brig-sh/brig/internal/buildinfo.gitCommit=8059e00a8a8741a94177aa19626886f63eb396e1"
+    "-X github.com/brig-sh/brig/internal/buildinfo.gitCommitTime=2026-10-31T12:08:40Z"
+    "-X github.com/brig-sh/brig/internal/buildinfo.gitDescribe=v${finalAttrs.version}-0-g8059e00"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # The tests are written for a source checkout: one of them expects a test
+  # binary built from a tarball to carry no commit. The stamped values above
+  # are for the shipped binaries only.
+  preCheck = ''
+    ldflags="-s -w"
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd brig \
+      --bash <($out/bin/brig completion bash) \
+      --fish <($out/bin/brig completion fish) \
+      --zsh <($out/bin/brig completion zsh)
+  '';
+
+  # On darwin the secret store tests write to the real login keychain.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Run coding agents in a microVM sandbox";
+    longDescription = ''
+      Brig boots a coding agent in a microVM and hands it a project directory
+      and named credentials, nothing else. This package holds the brig CLI,
+      the brigd session daemon and the brig-broker credential broker. It does
+      not include a runtime: on Linux Brig drives nerdctl with the urunc shim,
+      on macOS the hull runtime. `brig doctor` reports what is missing, and
+      https://brig.sh/docs/install/ says how to install the runtime.
+    '';
+    homepage = "https://brig.sh";
+    changelog = "https://github.com/brig-sh/brig/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "brig";
+    maintainers = with lib.maintainers; [ pmoust ];
+    platforms = lib.platforms.unix;
+  };
+})
