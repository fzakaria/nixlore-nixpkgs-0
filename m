From: "Ian Macalinao" <github@igm.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-worktree-runner: init at 2.11.1
Date: Sat, 06 Jun 2026 09:46:30 +0000
Message-ID: <528743.patch.431bd36f621c@nixpkgs.nixlore.dev>
In-Reply-To: <528743@nixpkgs.nixlore.dev>
References: <528743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528743/commits/431bd36f621c059e43f4e7fcf652d23ab485b62c
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/git-worktree-runner/package.nix        | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-worktree-runner/package.nix

diff --git a/pkgs/by-name/gi/git-worktree-runner/package.nix b/pkgs/by-name/gi/git-worktree-runner/package.nix
new file mode 100644
index 000000000000..246dcc497df8
--- /dev/null
+++ b/pkgs/by-name/gi/git-worktree-runner/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  bash,
+  coreutils,
+  findutils,
+  gawk,
+  git,
+  gnugrep,
+  gnused,
+  perl,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "git-worktree-runner";
+  version = "2.11.1";
+
+  src = fetchFromGitHub {
+    owner = "coderabbitai";
+    repo = "git-worktree-runner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w15Todxvy6VyVE3EryOq4lAb0uUaLvunRjNW+xIdgi8=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = [ bash ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/git-worktree-runner $out/bin
+    cp -r bin lib adapters templates $out/share/git-worktree-runner/
+
+    patchShebangs $out/share/git-worktree-runner/bin
+
+    for prog in git-gtr gtr; do
+      makeWrapper $out/share/git-worktree-runner/bin/$prog $out/bin/$prog \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            findutils
+            gawk
+            git
+            gnugrep
+            gnused
+            perl # shasum, used to trust .gtrconfig hooks
+          ]
+        }
+    done
+
+    installShellCompletion \
+      --cmd git-gtr \
+        --bash completions/gtr.bash \
+        --zsh  completions/_git-gtr \
+        --fish completions/git-gtr.fish
+    installShellCompletion --cmd gtr --bash completions/gtr.bash
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Bash-based Git worktree manager with editor and AI tool integration";
+    homepage = "https://github.com/coderabbitai/git-worktree-runner";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ macalinao ];
+    mainProgram = "git-gtr";
+    platforms = lib.platforms.unix;
+  };
+})
