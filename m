From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-native-issue: init at 1.3.3
Date: Sun, 17 May 2026 07:38:15 +0000
Message-ID: <521181.patch.3747cb0b6db8@nixpkgs.nixlore.dev>
In-Reply-To: <521181@nixpkgs.nixlore.dev>
References: <521181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521181/commits/3747cb0b6db887f180291a6dec428e9a22f0bcb5
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-native-issue/package.nix | 76 ++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-native-issue/package.nix

diff --git a/pkgs/by-name/gi/git-native-issue/package.nix b/pkgs/by-name/gi/git-native-issue/package.nix
new file mode 100644
index 000000000000..98ea17f1638e
--- /dev/null
+++ b/pkgs/by-name/gi/git-native-issue/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  coreutils,
+  git,
+  gnused,
+  jq,
+  gh,
+  glab,
+  makeWrapper,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "git-native-issue";
+  version = "1.3.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "remenoscodes";
+    repo = "git-native-issue";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XVdv3awJGqIzGtOsIbuDndHl4biNfQnLsgzSkTe/j1c=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/* $out/bin
+
+    for f in $out/bin/*; do
+      # "git-issue-lib" is not executable
+      [ "$(basename "$f")" = "git-issue-lib" ] && continue
+      wrapProgram $f --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          git
+          gnused
+          jq
+          gh
+          glab
+        ]
+      }
+    done
+
+    installManPage doc/*.1
+
+    installShellCompletion --cmd git-issue \
+      --bash contrib/completion/git-issue.bash \
+      --zsh contrib/completion/git-issue.zsh
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Distributed issue tracking embedded in Git — track issues locally, sync anywhere, no server required";
+    homepage = "https://github.com/remenoscodes/git-native-issue";
+    changelog = "https://github.com/remenoscodes/git-native-issue/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "git-issue";
+    platforms = lib.platforms.all;
+  };
+})
