From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npb: init at 1.0.0
Date: Wed, 26 Aug 2026 08:54:27 +0000
Message-ID: <556676.patch.2f364bf63082@nixpkgs.nixlore.dev>
In-Reply-To: <556676@nixpkgs.nixlore.dev>
References: <556676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556676/commits/2f364bf6308286fc9665d8ef6c5796e014d006f8
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

npb is an alternative to nixpkgs-review, with a focus on comparing build
results before and after any given change.
---
 pkgs/by-name/np/npb/package.nix | 85 +++++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/np/npb/package.nix

diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
new file mode 100644
index 000000000000..dc7d67f7c44d
--- /dev/null
+++ b/pkgs/by-name/np/npb/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  git,
+  nix-eval-jobs,
+  nix-output-monitor,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  # Use the version of nix that came with nix-eval-jobs per the upstream npb
+  # packaging.  This (a) keeps closure sizes down, since it means this package
+  # doesn't pull in both Nixpkgs' nix and nix-eval-jobs' nix, (b) removes any
+  # risk of incompatibilities between calls to nix inside and outside
+  # nix-eval-jobs, and (c) means that -- at time of writing -- we automatically
+  # get at least version v2.35 of nix, which npb needs, even though the default
+  # Nixpkgs nix version is v2.34.
+  inherit (nix-eval-jobs) nix;
+
+  buildCanExecuteHost = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "npb";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "samestep";
+    repo = "npb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pXatlxVJnrt8JFf+TPcUAL1U5mz4kWn8qfRtVHekYjA=";
+  };
+
+  cargoHash = "sha256-pZAaTweVR/JkTdtB4/FtXfSDPFTl1+cEdqx5finWMBk=";
+
+  nativeBuildInputs = lib.optional buildCanExecuteHost installShellFiles;
+
+  env = {
+    GIT_BIN = lib.getExe git;
+    NIX_BIN =
+      # nix must be at least v2.35, as npb depends on the lazy source copying
+      # added in that version.
+      assert lib.versionAtLeast nix.version "2.35";
+      lib.getExe nix;
+    NIX_STORE_BIN = lib.getExe' nix "nix-store";
+    NIX_INSTANTIATE_BIN = lib.getExe' nix "nix-instantiate";
+    NIX_EVAL_JOBS_BIN = lib.getExe nix-eval-jobs;
+    NOM_BIN = lib.getExe nix-output-monitor;
+  };
+
+  postInstall = lib.optionalString buildCanExecuteHost ''
+    completion_tmp_dir="$(mktemp -d --tmpdir)"
+    args=()
+    for shell in bash fish zsh; do
+        "$out"/bin/npb --completions "$shell" > "$completion_tmp_dir"/"$shell"
+        args+=("--$shell" "$completion_tmp_dir"/"$shell")
+    done
+    installShellCompletion --cmd npb "''${args[@]}"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nixpkgs build comparison tool";
+    longDescription = ''
+      A CLI tool to generate reports on the differences in build outcomes
+      between a pair of Nixpkgs commits.
+    '';
+    mainProgram = "npb";
+    homepage = "https://github.com/samestep/npb";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      samestep
+      me-and
+    ];
+  };
+})
