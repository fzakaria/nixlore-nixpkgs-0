From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-hunk-tool: init at 0.1.0-unstable-2026-06-05
Date: Mon, 12 Oct 2026 13:57:29 +0000
Message-ID: <573207.patch.24d29ad23d62@nixpkgs.nixlore.dev>
In-Reply-To: <573207@nixpkgs.nixlore.dev>
References: <573207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573207/commits/24d29ad23d62c016cfe7b16f9b7a6b41bcaff3bc
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-interactive hunk-level operations (split, squash, diffedit,
restore, absorb) for Jujutsu, built on git-surgeon. Upstream has no
tagged release yet, so pin the latest commit on the default branch.

Upstream ships agent skills under skills/, installed via
installAgentSkills. The integration tests spawn a real jj repository,
hence jujutsu, git and a writable HOME in nativeCheckInputs.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/jj/jj-hunk-tool/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-hunk-tool/package.nix

diff --git a/pkgs/by-name/jj/jj-hunk-tool/package.nix b/pkgs/by-name/jj/jj-hunk-tool/package.nix
new file mode 100644
index 000000000000..7bc63a45d6d7
--- /dev/null
+++ b/pkgs/by-name/jj/jj-hunk-tool/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+  installAgentSkills,
+  jujutsu,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jj-hunk-tool";
+  version = "0.1.0-unstable-2026-06-05";
+
+  src = fetchFromGitHub {
+    owner = "mvzink";
+    repo = "jj-hunk-tool";
+    rev = "817a3d19cab8ed9bf04ebf64f2f3073fe195d641";
+    hash = "sha256-HtuR2IL/WIq6+y8saHFAyquQ8cFGvvz0t3VqZXBQ7gI=";
+  };
+
+  cargoHash = "sha256-ncpm8g5In2Ih5cx3AnG2vPfGFy5oMnR012hBKqV4fYw=";
+
+  __structuredAttrs = true;
+
+  # Installs upstream's skills/ into $out/share/skills/jj-hunk-tool.
+  nativeBuildInputs = [ installAgentSkills ];
+
+  # Integration tests drive a real jj repository.
+  nativeCheckInputs = [
+    git
+    jujutsu
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Non-interactive hunk-level operations for Jujutsu (jj)";
+    homepage = "https://github.com/mvzink/jj-hunk-tool";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sei40kr ];
+    mainProgram = "jj-hunk-tool";
+  };
+})
